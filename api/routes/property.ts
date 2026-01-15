import express, { Request, Response } from "express";
import { PrismaClient } from "@prisma/client";
import { error } from "console";
import { truncate } from "fs";
import { authMiddleware } from "../middlewares/authMiddleware";
import { requireHost } from "../middlewares/requireHost";

const router = express.Router();
const prisma = new PrismaClient();

/**
 * @swagger
 * /properties:
 *   post:
 *     summary: Create a new property
 *     description: Create a property listing. Requires host role.
 *     tags: [Properties]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - hostId
 *               - title
 *               - description
 *               - propertyType
 *               - address
 *               - city
 *               - country
 *               - maxGuests
 *               - pricePerNight
 *             properties:
 *               hostId:
 *                 type: integer
 *                 example: 1
 *               title:
 *                 type: string
 *                 example: "Beautiful apartment in Paris"
 *               description:
 *                 type: string
 *                 example: "Cozy 2-bedroom apartment"
 *               propertyType:
 *                 type: string
 *                 example: "apartment"
 *               address:
 *                 type: string
 *                 example: "123 Rue de la Paix"
 *               city:
 *                 type: string
 *                 example: "Paris"
 *               country:
 *                 type: string
 *                 example: "France"
 *               postalCode:
 *                 type: string
 *                 example: "75001"
 *               maxGuests:
 *                 type: integer
 *                 example: 4
 *               bedrooms:
 *                 type: integer
 *                 example: 2
 *               beds:
 *                 type: integer
 *                 example: 2
 *               bathrooms:
 *                 type: number
 *                 example: 1.5
 *               pricePerNight:
 *                 type: number
 *                 example: 120.00
 *               cleaningFee:
 *                 type: number
 *                 example: 50.00
 *               currency:
 *                 type: string
 *                 example: "EUR"
 *               amenities:
 *                 type: object
 *               houseRules:
 *                 type: object
 *               instantBooking:
 *                 type: boolean
 *                 example: true
 *     responses:
 *       201:
 *         description: Property created successfully
 *       400:
 *         description: Missing required fields
 *       500:
 *         description: Server error
 */
router.post("/", authMiddleware, async (req: Request, res: Response) => {
  const userId = req.userId; // ← Utilise le userId du token JWT
  const {
    title,
    description,
    propertyType,
    address,
    city,
    country,
    postalCode,
    maxGuests,
    bedrooms,
    beds,
    bathrooms,
    pricePerNight,
    cleaningFee,
    currency,
    amenities,
    houseRules,
    instantBooking,
  } = req.body;

  if (!userId) {
    return res.status(401).json({
      result: false,
      error: "Authentication required",
    });
  }

  // Validation fields you need
  if (
    !title ||
    !description ||
    !propertyType ||
    !address ||
    !city ||
    !country ||
    !maxGuests ||
    !pricePerNight
  ) {
    return res.status(400).json({
      result: false,
      error:
        "Missing required fields: title, description, propertyType, address, city, country, maxGuests, pricePerNight",
    });
  }

  try {
    // AUTOMATIC HOST UPGRADE: Check if user is already host
    const user = await prisma.user.findUnique({
      where: { id: userId },
    });

    if (!user) {
      return res.status(404).json({
        result: false,
        error: "User not found",
      });
    }

    let becameHost = false;

    // If not host yet, make them a host
    if (!user.isHost) {
      await prisma.user.update({
        where: { id: userId },
        data: { isHost: true },
      });
      becameHost = true;
    }

    // AUTOMATIC HOST PROFILE CREATION: Check if hostProfile exists, create if first property
    const existingHostProfile = await prisma.hostProfile.findUnique({
      where: { userId },
    });

    if (!existingHostProfile) {
      // Create HostProfile for first-time host
      await prisma.hostProfile.create({
        data: {
          userId,
          isSuperhost: false,
          responseRate: 0,
          responseTimeHours: 24,
          averageRating: 0,
          hostSince: new Date(),
        },
      });
    }

    const newProperty = await prisma.property.create({
      data: {
        hostId: userId,
        title,
        description,
        propertyType,
        address,
        city,
        country,
        postalCode: postalCode || null,
        maxGuests: parseInt(maxGuests),
        bedrooms: bedrooms ? parseInt(bedrooms) : 0,
        beds: beds ? parseInt(beds) : 0,
        bathrooms: bathrooms ? parseFloat(bathrooms) : 1.0,
        pricePerNight: parseFloat(pricePerNight),
        cleaningFee: cleaningFee ? parseFloat(cleaningFee) : 0,
        currency: currency || "EUR",
        amenities: amenities || {},
        houseRules: houseRules || {},
        instantBooking: instantBooking === true || instantBooking === "true",
      },
      include: {
        host: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
          },
        },
      },
    });

    res.status(201).json({
      result: true,
      property: newProperty,
      message: becameHost
        ? "Property created successfully. You are now a host!"
        : "Property created successfully",
    });
  } catch (error) {
    console.error("Error creating property:", error);
    res.status(500).json({
      result: false,
      error: "Error during creation property.",
    });
  }
});

/**
 * @swagger
 * /properties:
 *   get:
 *     summary: List all properties
 *     description: Retrieve all properties with optional filters (city, country, price range, type)
 *     tags: [Properties]
 *     parameters:
 *       - in: query
 *         name: city
 *         schema:
 *           type: string
 *         description: Filter by city
 *       - in: query
 *         name: country
 *         schema:
 *           type: string
 *         description: Filter by country
 *       - in: query
 *         name: minPrice
 *         schema:
 *           type: number
 *         description: Minimum price per night
 *       - in: query
 *         name: maxPrice
 *         schema:
 *           type: number
 *         description: Maximum price per night
 *       - in: query
 *         name: propertyType
 *         schema:
 *           type: string
 *         description: Filter by property type (apartment, house, villa, etc.)
 *       - in: query
 *         name: isActive
 *         schema:
 *           type: boolean
 *         description: Filter by active status
 *     responses:
 *       200:
 *         description: List of properties retrieved successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 properties:
 *                   type: array
 *                   items:
 *                     type: object
 *                 count:
 *                   type: integer
 *                   example: 25
 *       500:
 *         description: Server error
 */
router.get("/", async (req: Request, res: Response) => {
  try {
    // Filtering options + PAGINATION
    const {
      city,
      country,
      maxPrice,
      minPrice,
      propertyType,
      isActive,
      page = "1",
      limit = "20",
    } = req.query;

    // Construction dynamic filter
    const where: {
      city?: { contains: string; mode: "insensitive" };
      country?: { contains: string; mode: "insensitive" };
      propertyType?: string;
      isActive?: boolean;
      pricePerNight?: { gte?: number; lte?: number };
    } = {};

    if (city) where.city = { contains: String(city), mode: "insensitive" };
    if (country)
      where.country = { contains: String(country), mode: "insensitive" };
    if (propertyType) where.propertyType = String(propertyType);
    if (isActive !== undefined) where.isActive = isActive === "true";
    else where.isActive = true; // Par défaut, afficher uniquement les propriétés actives

    if (minPrice || maxPrice) {
      where.pricePerNight = {};
      if (minPrice) where.pricePerNight.gte = parseFloat(String(minPrice));
      if (maxPrice) where.pricePerNight.lte = parseFloat(String(maxPrice));
    }

    // PAGINATION
    const pageNum = parseInt(page as string);
    const limitNum = parseInt(limit as string);
    const skip = (pageNum - 1) * limitNum;

    const [properties, totalCount] = await Promise.all([
      prisma.property.findMany({
        where: Object.keys(where).length > 0 ? where : undefined,
        skip,
        take: limitNum,
        include: {
          host: {
            select: {
              id: true,
              firstName: true,
              lastName: true,
              email: true,
              profilePicture: true,
            },
          },
          images: {
            where: { isCover: true },
            take: 1,
          },
          _count: {
            select: {
              reviews: true,
              bookings: true,
            },
          },
        },
        orderBy: {
          createdAt: "desc",
        },
      }),
      prisma.property.count({
        where: Object.keys(where).length > 0 ? where : undefined,
      }),
    ]);

    res.status(200).json({
      result: true,
      properties,
      pagination: {
        currentPage: pageNum,
        totalPages: Math.ceil(totalCount / limitNum),
        totalCount,
        limit: limitNum,
      },
    });
  } catch (error) {
    console.error("Error fetching properties:", error);
    res.status(500).json({
      result: false,
      error: "Error during properties recovery",
    });
  }
});

/**
 * @swagger
 * /properties/{id}:
 *   get:
 *     summary: Get property details
 *     description: Retrieve detailed information about a specific property including host info, images, and reviews
 *     tags: [Properties]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Property ID
 *     responses:
 *       200:
 *         description: Property details retrieved successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 property:
 *                   type: object
 *       400:
 *         description: Invalid property ID
 *       404:
 *         description: Property not found
 *       500:
 *         description: Server error
 */
router.get("/:id", async (req: Request, res: Response) => {
  const id = parseInt(req.params.id);

  if (isNaN(id)) {
    return res.status(400).json({
      result: false,
      error: "Invalid property ID",
    });
  }

  try {
    const property = await prisma.property.findUnique({
      where: { id },
      include: {
        host: {
          select: {
            id: true,
            firstName: true,
            lastName: true,
            email: true,
            phoneNumber: true,
            profilePicture: true,
            createdAt: true,
            hostProfile: {
              select: {
                isSuperhost: true,
                responseRate: true,
                responseTimeHours: true,
                averageRating: true,
                hostSince: true,
              },
            },
          },
        },
        images: {
          orderBy: {
            displayOrder: "asc",
          },
        },
        reviews: {
          take: 10,
          orderBy: {
            createdAt: "desc",
          },
          include: {
            author: {
              select: {
                firstName: true,
                lastName: true,
                profilePicture: true,
              },
            },
          },
        },
        _count: {
          select: {
            reviews: true,
            bookings: true,
          },
        },
      },
    });

    if (!property) {
      return res.status(404).json({
        result: false,
        error: "Property not found",
      });
    }

    // Increment view counter
    await prisma.property.update({
      where: { id },
      data: { viewCount: { increment: 1 } },
    });

    res.status(200).json({
      result: true,
      property,
    });
  } catch (error) {
    console.error("Error fetching property details:", error);
    res.status(500).json({
      result: false,
      error: "Error during property recovery",
    });
  }
});

/**
 * @swagger
 * /properties/{id}:
 *   put:
 *     summary: Update a property
 *     description: Update property details. Only the property owner can modify. SECURITY - Cannot modify hostId.
 *     tags: [Properties]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Property ID
 *     requestBody:
 *       required: false
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             properties:
 *               title:
 *                 type: string
 *               description:
 *                 type: string
 *               pricePerNight:
 *                 type: number
 *               maxGuests:
 *                 type: integer
 *               amenities:
 *                 type: object
 *     responses:
 *       200:
 *         description: Property updated successfully
 *       400:
 *         description: Invalid ID or no fields to update
 *       401:
 *         description: Authentication required
 *       403:
 *         description: You can only modify your own properties
 *       404:
 *         description: Property not found
 *       500:
 *         description: Server error
 */
router.put(
  "/:id",
  authMiddleware,
  requireHost,
  async (req: Request, res: Response) => {
    const id = parseInt(req.params.id);
    const userId = req.userId;

    if (isNaN(id)) {
      return res.status(400).json({
        result: false,
        error: "Invalid property ID",
      });
    }

    if (!userId) {
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    try {
      // Verify property exists
      const existingProperty = await prisma.property.findUnique({
        where: { id },
      });

      if (!existingProperty) {
        return res
          .status(404)
          .json({ result: false, error: "Property not found." });
      }

      // SECURITY: Verify ownership - Only the property owner can update it
      if (existingProperty.hostId !== userId) {
        return res.status(403).json({
          result: false,
          error: "You can only modify your own properties.",
        });
      }

      // Allowed fields for update (SECURITY: hostId is NOT allowed)
      const allowedFields = [
        "title",
        "description",
        "propertyType",
        "address",
        "city",
        "country",
        "postalCode",
        "maxGuests",
        "bedrooms",
        "beds",
        "bathrooms",
        "pricePerNight",
        "cleaningFee",
        "currency",
        "amenities",
        "houseRules",
        "instantBooking",
        "isActive",
      ];

      const updateData: Record<string, string | number | boolean | object> = {};

      for (const field of allowedFields) {
        if (req.body[field] !== undefined) {
          // Type conversion for numeric fields
          if (["maxGuests", "bedrooms", "beds"].includes(field)) {
            updateData[field] = parseInt(req.body[field]);
          } else if (
            ["bathrooms", "pricePerNight", "cleaningFee"].includes(field)
          ) {
            updateData[field] = parseFloat(req.body[field]);
          } else if (field === "instantBooking" || field === "isActive") {
            updateData[field] =
              req.body[field] === true || req.body[field] === "true";
          } else {
            updateData[field] = req.body[field];
          }
        }
      }

      if (Object.keys(updateData).length === 0) {
        return res.status(400).json({
          result: false,
          error: "No valid fields to update.",
        });
      }

      // Update property
      const updatedProperty = await prisma.property.update({
        where: { id },
        data: updateData,
        include: {
          host: {
            select: {
              id: true,
              firstName: true,
              lastName: true,
              email: true,
            },
          },
        },
      });

      res.status(200).json({
        result: true,
        property: updatedProperty,
        message: "Property updated successfully.",
      });
    } catch (error) {
      console.error("Error updating property:", error);
      res.status(500).json({
        result: false,
        error: "Error during property update.",
      });
    }
  }
);

/**
 * @swagger
 * /properties/{id}:
 *   delete:
 *     summary: Delete a property
 *     description: Soft delete a property (sets isActive to false). Cannot delete properties with active bookings.
 *     tags: [Properties]
 *     parameters:
 *       - in: path
 *         name: id
 *         required: true
 *         schema:
 *           type: integer
 *         description: Property ID
 *     responses:
 *       200:
 *         description: Property deleted successfully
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
 *                   example: "Property deleted successfully"
 *                 property:
 *                   type: object
 *       400:
 *         description: Invalid ID or property has active bookings
 *       404:
 *         description: Property not found
 *       500:
 *         description: Server error
 */
router.delete(
  "/:id",
  authMiddleware,
  requireHost,
  async (req: Request, res: Response) => {
    const id = parseInt(req.params.id);
    const userId = req.userId;

    if (isNaN(id)) {
      return res.status(400).json({
        result: false,
        error: "Invalid property ID",
      });
    }

    if (!userId) {
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    try {
      // check if property exist
      const existingProperty = await prisma.property.findUnique({
        where: { id },
        include: {
          bookings: {
            where: {
              status: {
                in: ["pending", "confirmed"],
              },
            },
          },
        },
      });

      if (!existingProperty) {
        return res.status(404).json({
          result: false,
          error: "Property not found",
        });
      }

      // SECURITY: Verify ownership - Only the property owner can delete it
      if (existingProperty.hostId !== userId) {
        return res.status(403).json({
          result: false,
          error: "You can only delete your own properties.",
        });
      }

      // Check if property has active bookings
      if (existingProperty.bookings.length > 0) {
        return res.status(400).json({
          result: false,
          error:
            "Cannot delete property with active bookings. Cancel all bookings first.",
        });
      }

      // Soft delete the property
      await prisma.property.update({
        where: { id },
        data: {
          isActive: false,
        },
      });

      res.status(200).json({
        result: true,
        message: "Property deleted successfully",
      });
    } catch (error) {
      console.error("Error deleting property:", error);
      res.status(500).json({
        result: false,
        error: "Error during property deletion",
      });
    }
  }
);

export default router;
