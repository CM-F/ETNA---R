import express, { Request, Response } from "express";
import { PrismaClient } from "@prisma/client";
import { authMiddleware } from "../middlewares/authMiddleware";
import { requireGuest } from "../middlewares/requireGuest";

const router = express.Router();
const prisma = new PrismaClient();

/**
 * @swagger
 * /bookings:
 *   post:
 *     summary: Create a new booking
 *     description: Create a booking for a property. Requires authentication.
 *     tags: [Bookings]
 *     security:
 *       - bearerAuth: []
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - propertyId
 *               - checkInDate
 *               - checkOutDate
 *               - numberOfGuests
 *               - totalPrice
 *             properties:
 *               propertyId:
 *                 type: integer
 *                 example: 1
 *               checkInDate:
 *                 type: string
 *                 format: date
 *                 example: "2025-12-20"
 *               checkOutDate:
 *                 type: string
 *                 format: date
 *                 example: "2025-12-25"
 *               numberOfGuests:
 *                 type: integer
 *                 example: 2
 *               totalPrice:
 *                 type: number
 *                 format: float
 *                 example: 500.00
 *     responses:
 *       201:
 *         description: Booking created successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 booking:
 *                   type: object
 *       400:
 *         description: Missing required fields or invalid data
 *       401:
 *         description: Authentication required
 *       500:
 *         description: Server error
 */
router.post(
  "/",
  authMiddleware,
  requireGuest,
  async (req: Request, res: Response) => {
    console.log("=== POST /bookings START ===");
    console.log("req.body:", req.body);
    console.log("req.userId:", req.userId);

    // Recovery user's ID with JWT middleware
    const guestId = req.userId;
    const { propertyId, checkInDate, checkOutDate, numberOfGuests } = req.body;

    console.log("Extracted data:", {
      guestId,
      propertyId,
      checkInDate,
      checkOutDate,
      numberOfGuests,
    });

    if (!guestId) {
      console.log("ERROR: No guestId");
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    // VALIDATION: Required fields
    if (!propertyId || !checkInDate || !checkOutDate || !numberOfGuests) {
      console.log("ERROR: Missing required fields");
      return res.status(400).json({
        result: false,
        error:
          "Missing required fields: propertyId, checkInDate, checkOutDate, numberOfGuests",
      });
    }

    try {
      console.log("1. Looking for property:", propertyId);
      // VALIDATION: Verify property exists and is active
      const property = await prisma.property.findUnique({
        where: { id: parseInt(propertyId) },
      });

      console.log("2. Property found:", property ? "YES" : "NO");

      if (!property) {
        return res
          .status(404)
          .json({ result: false, error: "Property not found." });
      }

      if (!property.isActive) {
        return res
          .status(400)
          .json({ result: false, error: "Property is not available." });
      }

      console.log("3. Parsing dates...");
      // VALIDATION: Check dates (checkIn must be before checkOut)
      const checkIn = new Date(checkInDate);
      const checkOut = new Date(checkOutDate);
      const now = new Date();

      console.log("Dates parsed:", { checkIn, checkOut, now });

      if (checkIn >= checkOut) {
        console.log("ERROR: Check-in >= check-out");
        return res.status(400).json({
          result: false,
          error: "Check-out date must be after check-in date.",
        });
      }

      if (checkIn < now) {
        console.log("ERROR: Check-in in the past");
        return res.status(400).json({
          result: false,
          error: "Check-in date cannot be in the past.",
        });
      }

      console.log("4. Checking guest capacity...");
      // VALIDATION: Verify guest capacity
      if (numberOfGuests > property.maxGuests) {
        console.log("ERROR: Too many guests");
        return res.status(400).json({
          result: false,
          error: `Property can only accommodate ${property.maxGuests} guests.`,
        });
      }

      console.log("5. Checking availability...");
      // AVAILABILITY CHECK: Verify no overlapping bookings for this property
      const overlappingBookings = await prisma.booking.findMany({
        where: {
          propertyId: parseInt(propertyId),
          status: { in: ["pending", "confirmed"] },
          OR: [
            {
              checkInDate: { lte: checkOut },
              checkOutDate: { gte: checkIn },
            },
          ],
        },
      });

      console.log("Overlapping bookings:", overlappingBookings.length);

      if (overlappingBookings.length > 0) {
        console.log("ERROR: Property not available");
        return res.status(400).json({
          result: false,
          error: "Property is not available for the selected dates.",
        });
      }

      console.log("6. Calculating price...");
      // AUTOMATIC PRICE CALCULATION
      const numberOfNights = Math.ceil(
        (checkOut.getTime() - checkIn.getTime()) / (1000 * 60 * 60 * 24)
      );
      const subtotal = numberOfNights * Number(property.pricePerNight);
      const cleaningFee = Number(property.cleaningFee) || 0;
      const totalPrice = subtotal + cleaningFee;

      console.log("Price calculated:", {
        numberOfNights,
        subtotal,
        cleaningFee,
        totalPrice,
      });

      console.log("7. Creating booking in DB...");
      // Create booking with calculated price
      const newBooking = await prisma.booking.create({
        data: {
          propertyId: parseInt(propertyId),
          guestId,
          checkInDate: checkIn,
          checkOutDate: checkOut,
          numberOfGuests: parseInt(numberOfGuests),
          pricePerNight: property.pricePerNight,
          totalPrice,
          status: "pending",
          paymentStatus: "pending",
        },
        include: {
          property: {
            select: {
              title: true,
              address: true,
              pricePerNight: true,
              cleaningFee: true,
            },
          },
          guest: {
            select: { firstName: true, lastName: true, email: true },
          },
        },
      });

      console.log("8. Booking created successfully:", newBooking.id);

      res.status(201).json({
        result: true,
        booking: newBooking,
        priceDetails: {
          numberOfNights,
          pricePerNight: property.pricePerNight,
          subtotal,
          cleaningFee,
          totalPrice,
        },
      });
    } catch (error) {
      console.error("=== ERROR CREATING BOOKING ===");
      console.error("Error details:", error);
      console.error(
        "Error stack:",
        error instanceof Error ? error.stack : "No stack"
      );
      res
        .status(500)
        .json({ result: false, error: "Error during booking creation." });
    }
  }
);

/**
 * @swagger
 * /bookings:
 *   get:
 *     summary: List all bookings
 *     description: Retrieve all bookings with role-based filtering
 *     tags: [Bookings]
 *     security:
 *       - bearerAuth: []
 *     responses:
 *       200:
 *         description: List of bookings retrieved successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 bookings:
 *                   type: array
 *                   items:
 *                     type: object
 *       401:
 *         description: Authentication required
 *       500:
 *         description: Server error
 */
router.get("/", authMiddleware, async (req: Request, res: Response) => {
  const userId = req.userId;
  const { page = "1", limit = "10", role } = req.query;

  if (!userId) {
    return res
      .status(401)
      .json({ result: false, error: "Authentication required." });
  }

  try {
    // Get user to determine role
    const user = await prisma.user.findUnique({
      where: { id: userId },
      select: { isGuest: true, isHost: true, isAdmin: true },
    });

    if (!user) {
      return res.status(404).json({ result: false, error: "User not found." });
    }

    // ROLE-BASED FILTERING: Guest sees their bookings, Host sees bookings for their properties
    const where: { guestId?: number; property?: { hostId: number } } = {};
    if (role === "guest" || (user.isGuest && !role)) {
      // Show bookings made BY this user
      where.guestId = userId;
    } else if (role === "host" || (user.isHost && !role)) {
      // Show bookings FOR properties owned by this user
      where.property = { hostId: userId };
    } else if (!user.isAdmin) {
      // Non-admin users without specific role see their own bookings by default
      where.guestId = userId;
    }
    // Admin with no role filter sees all bookings (no where clause)

    // PAGINATION
    const pageNum = parseInt(page as string);
    const limitNum = parseInt(limit as string);
    const skip = (pageNum - 1) * limitNum;

    const [bookings, totalCount] = await Promise.all([
      prisma.booking.findMany({
        where,
        skip,
        take: limitNum,
        include: {
          property: {
            select: {
              id: true,
              title: true,
              address: true,
              city: true,
              country: true,
            },
          },
          guest: {
            select: { id: true, firstName: true, lastName: true, email: true },
          },
        },
        orderBy: { createdAt: "desc" },
      }),
      prisma.booking.count({ where }),
    ]);

    res.status(200).json({
      result: true,
      bookings,
      pagination: {
        currentPage: pageNum,
        totalPages: Math.ceil(totalCount / limitNum),
        totalCount,
        limit: limitNum,
      },
    });
  } catch (error) {
    console.error("Error retrieving bookings:", error);
    res
      .status(500)
      .json({ result: false, error: "Error during bookings retrieval." });
  }
});

/**
 * @swagger
 * /bookings/{id}:
 *   get:
 *     summary: Get booking details
 *     description: Retrieve details of a specific booking by ID. Requires authentication.
 *     tags: [Bookings]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Booking ID
 *     responses:
 *       200:
 *         description: Booking details retrieved successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 booking:
 *                   type: object
 *       400:
 *         description: Invalid booking ID
 *       404:
 *         description: Booking not found
 *       401:
 *         description: Authentication required
 *       500:
 *         description: Server error
 */
router.get("/:id", authMiddleware, async (req: Request, res: Response) => {
  const id = parseInt(req.params.id);

  if (isNaN(id)) {
    return res
      .status(400)
      .json({ result: false, error: "Invalid booking ID." });
  }

  try {
    const booking = await prisma.booking.findUnique({
      where: { id },
      include: {
        property: {
          select: { title: true, address: true, pricePerNight: true },
        },
        guest: {
          select: { firstName: true, lastName: true, email: true },
        },
      },
    });

    if (!booking) {
      return res
        .status(404)
        .json({ result: false, error: "Booking not found." });
    }

    res.status(200).json({ result: true, booking });
  } catch (error) {
    res
      .status(500)
      .json({ result: false, error: "Error during booking retrieval." });
  }
});

/**
 * @swagger
 * /bookings/{id}:
 *   put:
 *     summary: Update a booking
 *     description: Update booking details. Only the booking owner can modify pending bookings.
 *     tags: [Bookings]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Booking ID
 *     requestBody:
 *       required: false
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               checkInDate:
 *                 type: string
 *                 format: date
 *                 example: "2025-12-20"
 *               checkOutDate:
 *                 type: string
 *                 format: date
 *                 example: "2025-12-25"
 *               numberOfGuests:
 *                 type: integer
 *                 example: 3
 *               totalPrice:
 *                 type: number
 *                 format: float
 *                 example: 600.00
 *     responses:
 *       200:
 *         description: Booking updated successfully
 *       400:
 *         description: Invalid ID or cannot modify non-pending booking
 *       401:
 *         description: Authentication required
 *       403:
 *         description: You can only modify your own bookings
 *       404:
 *         description: Booking not found
 *       500:
 *         description: Server error
 */
router.put(
  "/:id",
  authMiddleware,
  requireGuest,
  async (req: Request, res: Response) => {
    const id = parseInt(req.params.id);
    const userId = req.userId;
    const { checkInDate, checkOutDate, numberOfGuests, totalPrice } = req.body;

    if (isNaN(id)) {
      return res
        .status(400)
        .json({ result: false, error: "Invalid booking ID." });
    }

    if (!userId) {
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    try {
      // Conditions to make modifications
      const existingBooking = await prisma.booking.findUnique({
        where: { id },
      });
      if (!existingBooking) {
        return res
          .status(404)
          .json({ result: false, error: "Booking not found." });
      }

      if (existingBooking.guestId !== userId) {
        return res.status(403).json({
          result: false,
          error: "You can only change your own bookings.",
        });
      }

      if (existingBooking.status !== "pending") {
        return res.status(400).json({
          result: false,
          error: "You can only change pending bookings.",
        });
      }

      // SECURITY: Build update data - NEVER allow userId or propertyId modification
      const updateData: {
        checkInDate?: Date;
        checkOutDate?: Date;
        numberOfGuests?: number;
        totalPrice?: number;
      } = {};
      // Parse new dates if provided
      const newCheckIn = checkInDate
        ? new Date(checkInDate)
        : existingBooking.checkInDate;
      const newCheckOut = checkOutDate
        ? new Date(checkOutDate)
        : existingBooking.checkOutDate;
      const newNumberOfGuests = numberOfGuests
        ? parseInt(numberOfGuests)
        : existingBooking.numberOfGuests;

      // VALIDATION: Check dates if being modified
      if (checkInDate || checkOutDate) {
        if (newCheckIn >= newCheckOut) {
          return res.status(400).json({
            result: false,
            error: "Check-out date must be after check-in date.",
          });
        }

        const now = new Date();
        if (newCheckIn < now) {
          return res.status(400).json({
            result: false,
            error: "Check-in date cannot be in the past.",
          });
        }

        // Check availability for new dates (exclude current booking)
        const overlappingBookings = await prisma.booking.findMany({
          where: {
            propertyId: existingBooking.propertyId,
            id: { not: id },
            status: { in: ["pending", "confirmed"] },
            OR: [
              {
                checkInDate: { lte: newCheckOut },
                checkOutDate: { gte: newCheckIn },
              },
            ],
          },
        });

        if (overlappingBookings.length > 0) {
          return res.status(400).json({
            result: false,
            error: "Property is not available for the selected dates.",
          });
        }

        updateData.checkInDate = newCheckIn;
        updateData.checkOutDate = newCheckOut;
      }

      // VALIDATION: Check guest capacity if modified
      if (numberOfGuests) {
        const property = await prisma.property.findUnique({
          where: { id: existingBooking.propertyId },
        });
        if (property && newNumberOfGuests > property.maxGuests) {
          return res.status(400).json({
            result: false,
            error: `Property can only accommodate ${property.maxGuests} guests.`,
          });
        }
        updateData.numberOfGuests = newNumberOfGuests;
      }

      // RECALCULATE PRICE if dates changed
      if (checkInDate || checkOutDate) {
        const property = await prisma.property.findUnique({
          where: { id: existingBooking.propertyId },
        });
        if (property) {
          const numberOfNights = Math.ceil(
            (newCheckOut.getTime() - newCheckIn.getTime()) /
              (1000 * 60 * 60 * 24)
          );
          const subtotal = numberOfNights * Number(property.pricePerNight);
          const cleaningFee = Number(property.cleaningFee) || 0;
          updateData.totalPrice = subtotal + cleaningFee;
        }
      }

      // Update when conditions are ok
      const updatedBooking = await prisma.booking.update({
        where: { id },
        data: updateData,
        include: {
          property: {
            select: {
              title: true,
              address: true,
              pricePerNight: true,
              cleaningFee: true,
            },
          },
          guest: {
            select: { firstName: true, lastName: true, email: true },
          },
        },
      });

      res.status(200).json({
        result: true,
        booking: updatedBooking,
        message: "Booking updated successfully.",
      });
    } catch (error) {
      res.status(500).json({ result: false, error: "Error during update." });
    }
  }
);

/**
 * @swagger
 * /bookings/{id}:
 *   delete:
 *     summary: Cancel a booking
 *     description: Cancel a booking (soft delete). Only the booking owner can cancel.
 *     tags: [Bookings]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Booking ID
 *     requestBody:
 *       required: false
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               reason:
 *                 type: string
 *                 example: "Change of plans"
 *     responses:
 *       200:
 *         description: Booking cancelled successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 message:
 *                   type: string
 *                   example: "Booking cancelled successfully."
 *                 booking:
 *                   type: object
 *       400:
 *         description: Invalid ID or booking already cancelled
 *       401:
 *         description: Authentication required
 *       403:
 *         description: You can only cancel your own bookings
 *       404:
 *         description: Booking not found
 *       500:
 *         description: Server error
 */
router.delete(
  "/:id",
  authMiddleware,
  requireGuest,
  async (req: Request, res: Response) => {
    const id = parseInt(req.params.id);
    const userId = req.userId;
    const { checkInDate, checkOutDate, numberOfGuests, totalPrice } = req.body;

    if (isNaN(id)) {
      return res
        .status(400)
        .json({ result: false, error: "Invalid booking ID." });
    }

    if (!userId) {
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    try {
      // Conditions to delete
      const existingBooking = await prisma.booking.findUnique({
        where: { id },
      });
      if (!existingBooking) {
        return res
          .status(404)
          .json({ result: false, error: "Booking not found." });
      }

      if (existingBooking.guestId !== userId) {
        return res.status(403).json({
          result: false,
          error: "You can only change your own bookings.",
        });
      }

      if (existingBooking.status === "cancelled") {
        return res
          .status(400)
          .json({ result: false, error: "Booking is already cancelled." });
      }

      // Soft delete
      await prisma.booking.update({
        where: { id },
        data: {
          status: "cancelled",
          cancelledAt: new Date(),
          cancellationReason: req.body.reason || "Cancelled by user.",
        },
      });

      res.status(200).json({
        result: true,
        message: "Booking cancelled successfully.",
      });
    } catch (error) {
      res
        .status(500)
        .json({ result: false, error: "Error during cancellation." });
    }
  }
);

export default router;
