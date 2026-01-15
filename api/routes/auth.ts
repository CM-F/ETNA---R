import express, { Request, Response, NextFunction } from "express";
import { validatePhoneNumber } from "../middlewares/userValidator.js";
import { handleValidationErrors } from "../middlewares/handleError.js";
import jwt from "jsonwebtoken";
import bcrypt from "bcrypt";
import crypto from "crypto";
import { PrismaClient } from "@prisma/client";
import { checkBody } from "../utils/checkBody.js";
import { checkEmailFormat } from "../utils/checkEmailFormat.js";
import { checkPasswordStandard } from "../utils/checkPasswordStandard.js";
import { RegisterRequestBody, LoginRequestBody } from "../types/auth.types.js";
import { authMiddleware } from "../middlewares/authMiddleware.js";

const router = express.Router();
const prisma = new PrismaClient();

/**git
 * @swagger
 * /auth/register:
 *   post:
 *     summary: Create a new user account
 *     description: Register a new user with email, password, firstName, and lastName. Password must meet complexity requirements.
 *     tags: [Authentication]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - email
 *               - password
 *               - firstName
 *               - lastName
 *             properties:
 *               email:
 *                 type: string
 *                 format: email
 *                 example: user@example.com
 *               password:
 *                 type: string
 *                 format: password
 *                 minLength: 8
 *                 example: MyP@ssw0rd
 *                 description: Must contain uppercase, lowercase, digit, and special character
 *               firstName:
 *                 type: string
 *                 example: John
 *               lastName:
 *                 type: string
 *                 example: Doe
 *     responses:
 *       200:
 *         description: User registered successfully
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 token:
 *                   type: string
 *                   example: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
 *                 user:
 *                   type: object
 *                   properties:
 *                     id:
 *                       type: integer
 *                     email:
 *                       type: string
 *                     firstName:
 *                       type: string
 *                     lastName:
 *                       type: string
 *       400:
 *         description: Validation error (missing fields, invalid email, weak password, user exists)
 *       500:
 *         description: Server error during registration
 */
router.post(
  "/register",
  validatePhoneNumber,
  handleValidationErrors,

  async (req: Request<{}, {}, RegisterRequestBody>, res: Response) => {
    try {
      // Validate required fields
      if (
        !checkBody(req.body, ["email", "password", "firstName", "lastName"])
      ) {
        return res.json({ result: false, error: "Missing fields" });
      }

      // Validate email format
      const checkEmailResult = checkEmailFormat(req.body.email);
      if (!checkEmailResult.result) {
        return res.json(checkEmailResult);
      }

      // Validate password complexity
      const checkPasswordStandardResult = checkPasswordStandard(
        req.body.password
      );
      if (!checkPasswordStandardResult.result) {
        return res.json(checkPasswordStandardResult);
      }

      // Check if user already exists
      // Normalize email: remove extra spaces and convert to lowercase for consistent comparison
      const email: string = req.body.email.trim().toLowerCase();
      const user = await prisma.user.findUnique({
        where: { email },
      });

      if (user !== null) {
        return res.json({ result: false, error: "User already exists" });
      }

      // Hash the password using bcrypt
      // The second parameter (10) is the salt rounds - higher = more secure but slower
      const hashedPassword: string = await bcrypt.hash(req.body.password, 10);
      const phoneNumber: string | null = req.body.phoneNumber ?? null;

      // Create the user
      const newUser = await prisma.user.create({
        data: {
          email: email,
          passwordHash: hashedPassword,
          firstName: req.body.firstName,
          lastName: req.body.lastName,
          phoneNumber: phoneNumber,
          emailVerified: true,
          phoneVerified: phoneNumber !== null,
          isGuest: true,
          isHost: false,
          isAdmin: true,
        },
      });

      // Generate JWT token
      // Token contains user ID and email, signed with secret key
      // expiresIn: '24h' means token will be valid for 24 hours
      const accessToken: string = jwt.sign(
        { userId: newUser.id, email: newUser.email },
        process.env.JWT_SECRET || "your-secret-key",
        { expiresIn: "1h" } // Short-lived access token
      );

      // Generate refresh token (long-lived, stored in database)
      const refreshToken: string = crypto.randomBytes(64).toString("hex");
      const refreshTokenExpiresAt = new Date();
      refreshTokenExpiresAt.setDate(refreshTokenExpiresAt.getDate() + 7); // 7 days

      await prisma.refreshToken.create({
        data: {
          userId: newUser.id,
          token: refreshToken,
          expiresAt: refreshTokenExpiresAt,
          ipAddress: req.ip || req.socket.remoteAddress || null,
          userAgent: req.get("User-Agent") || null,
        },
      });

      return res.json({
        result: true,
        accessToken,
        refreshToken,
        expiresIn: 3600, // 15 minutes in seconds
        user: {
          id: newUser.id,
          email: newUser.email,
          firstName: newUser.firstName,
          lastName: newUser.lastName,
        },
      });
    } catch (error: unknown) {
      console.error("Error during registration:", error);
      return res.status(500).json({
        result: false,
        error: "Server error during registration",
      });
    }
  }
);

/**
 * @swagger
 * /auth/login:
 *   post:
 *     summary: Authenticate user
 *     description: Login with email and password to receive a JWT token
 *     tags: [Authentication]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - email
 *               - password
 *             properties:
 *               email:
 *                 type: string
 *                 format: email
 *                 example: user@example.com
 *               password:
 *                 type: string
 *                 format: password
 *                 example: MyP@ssw0rd
 *     responses:
 *       200:
 *         description: Login successful
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 token:
 *                   type: string
 *                   example: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
 *                 user:
 *                   type: object
 *                   properties:
 *                     id:
 *                       type: integer
 *                     email:
 *                       type: string
 *                     firstName:
 *                       type: string
 *                     lastName:
 *                       type: string
 *                     phone:
 *                       type: string
 *       400:
 *         description: Invalid credentials or validation error
 *       500:
 *         description: Server error during login
 */
router.post(
  "/login",
  async (req: Request<{}, {}, LoginRequestBody>, res: Response) => {
    try {
      // Validate required fields
      if (!checkBody(req.body, ["email", "password"])) {
        return res.json({ result: false, error: "Missing fields" });
      }

      // Validate email format
      const checkEmailResult = checkEmailFormat(req.body.email);
      if (!checkEmailResult.result) {
        return res.json(checkEmailResult);
      }

      // Find the user
      // Normalize email: remove extra spaces and convert to lowercase for consistent lookup
      const email: string = req.body.email.trim().toLowerCase();
      const user = await prisma.user.findUnique({
        where: { email },
      });

      if (!user) {
        return res.json({
          result: false,
          error: "Invalid email or password",
        });
      }

      // Verify the password
      // bcrypt.compare() securely compares plain text password with hashed password
      const isPasswordValid: boolean = await bcrypt.compare(
        req.body.password,
        user.passwordHash
      );

      if (!isPasswordValid) {
        return res.json({
          result: false,
          error: "Invalid email or password",
        });
      }

      // Generate JWT token
      const accessToken: string = jwt.sign(
        { userId: user.id, email: user.email },
        process.env.JWT_SECRET || "your-secret-key",
        { expiresIn: "1h" } // Short-lived access token
      );

      // Generate refresh token
      const refreshToken: string = crypto.randomBytes(64).toString("hex");
      const refreshTokenExpiresAt = new Date();
      refreshTokenExpiresAt.setDate(refreshTokenExpiresAt.getDate() + 7); // 7 days

      await prisma.refreshToken.create({
        data: {
          userId: user.id,
          token: refreshToken,
          expiresAt: refreshTokenExpiresAt,
          ipAddress: req.ip || req.socket.remoteAddress || null,
          userAgent: req.get("User-Agent") || null,
        },
      });

      await prisma.user.update({
        where: { id: user.id },
        data: { lastLoginAt: new Date() },
      });

      return res.json({
        result: true,
        accessToken,
        refreshToken,
        expiresIn: 3600, // 15 minutes in seconds
        user: {
          id: user.id,
          email: user.email,
          firstName: user.firstName,
          lastName: user.lastName,
          phone: user.phoneNumber,
          lastLoginAt: user.lastLoginAt,
        },
      });
    } catch (error: unknown) {
      console.error("Error during login:", error);
      return res.status(500).json({
        result: false,
        error: "Server error during login",
      });
    }
  }
);

/**
 * @swagger
 * /auth/logout:
 *   post:
 *     summary: Logout user
 *     description: Verify JWT token validity. Stateless logout - client must remove token from storage.
 *     tags: [Authentication]
 *     security:
 *       - bearerAuth: []
 *     parameters:
 *       - in: header
 *         name: Authorization
 *         required: true
 *         schema:
 *           type: string
 *           example: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
 *         description: JWT token in format "Bearer <token>"
 *     responses:
 *       200:
 *         description: Logout successful - token is valid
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
 *                   example: Logged out
 *       401:
 *         description: Missing or invalid token
 */
router.post("/logout", (req: Request, res: Response) => {
  // Extract JWT token from Authorization header
  // Format expected: "Bearer <token>", so we split by space and take the second part [1]
  const token = req.headers.authorization?.split(" ")[1];

  if (!token) {
    return res.status(401).json({
      result: false,
      error: "Missing token",
    });
  }

  try {
    // Verify token is valid and not expired
    // If token is invalid or expired, jwt.verify() will throw an error
    jwt.verify(token, process.env.JWT_SECRET || "your-secret-key");
  } catch (error: unknown) {
    console.error("Error verifying token", error);
    return res.status(401).json({
      result: false,
      error: "Server error during token verification",
    });
  }

  return res.json({
    result: true,
    message: "Logged out",
  });
});

/**
 * @swagger
 * /auth/refresh-token:
 *   post:
 *     summary: Refresh access token
 *     description: Exchange a valid refresh token for a new access token
 *     tags: [Authentication]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - refreshToken
 *             properties:
 *               refreshToken:
 *                 type: string
 *                 example: "a1b2c3d4e5f6..."
 *     responses:
 *       200:
 *         description: New access token generated
 *         content:
 *           application/json:
 *             schema:
 *               type: object
 *               properties:
 *                 result:
 *                   type: boolean
 *                   example: true
 *                 accessToken:
 *                   type: string
 *                 expiresIn:
 *                   type: integer
 *                   example: 900
 *       400:
 *         description: Missing refresh token
 *       401:
 *         description: Invalid or expired refresh token
 *       500:
 *         description: Server error
 */
router.post("/refresh-token", async (req: Request, res: Response) => {
  try {
    const { refreshToken } = req.body;

    if (!refreshToken) {
      return res.status(400).json({
        result: false,
        error: "Refresh token is required",
      });
    }

    // Find refresh token in database
    const storedToken = await prisma.refreshToken.findUnique({
      where: { token: refreshToken },
      include: { user: true },
    });

    if (!storedToken) {
      return res.status(401).json({
        result: false,
        error: "Invalid refresh token",
      });
    }

    // Check if token is expired
    if (storedToken.expiresAt < new Date()) {
      // Delete expired token
      await prisma.refreshToken.delete({
        where: { id: storedToken.id },
      });

      return res.status(401).json({
        result: false,
        error: "Refresh token expired",
      });
    }

    // Check if token is revoked
    if (storedToken.isRevoked) {
      return res.status(401).json({
        result: false,
        error: "Refresh token has been revoked",
      });
    }

    // Generate new access token
    const newAccessToken = jwt.sign(
      { userId: storedToken.userId, email: storedToken.user.email },
      process.env.JWT_SECRET || "your-secret-key",
      { expiresIn: "1h" }
    );

    return res.json({
      result: true,
      accessToken: newAccessToken,
      expiresIn: 3600, // 15 minutes in seconds
    });
  } catch (error: unknown) {
    console.error("Error refreshing token:", error);
    return res.status(500).json({
      result: false,
      error: "Server error during token refresh",
    });
  }
});

/**
 * @swagger
 * /auth/forgot-password:
 *   post:
 *     summary: Request password reset
 *     description: Send password reset email with token (requires nodemailer configuration)
 *     tags: [Authentication]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - email
 *             properties:
 *               email:
 *                 type: string
 *                 format: email
 *                 example: user@example.com
 *     responses:
 *       200:
 *         description: Password reset email sent (always returns success for security)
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
 *                   example: "If your email exists, you will receive reset instructions"
 *       400:
 *         description: Missing email
 *       500:
 *         description: Server error
 */
router.post("/forgot-password", async (req: Request, res: Response) => {
  try {
    const { email } = req.body;

    if (!email) {
      return res.status(400).json({
        result: false,
        error: "Email is required",
      });
    }

    // Validate email format
    const checkEmailResult = checkEmailFormat(email);
    if (!checkEmailResult.result) {
      // For security, don't reveal if email exists or not
      return res.json({
        result: true,
        message:
          "If your email exists in our system, you will receive reset instructions",
      });
    }

    const normalizedEmail = email.trim().toLowerCase();
    const user = await prisma.user.findUnique({
      where: { email: normalizedEmail },
    });

    // For security: Always return success even if user doesn't exist
    if (!user) {
      return res.json({
        result: true,
        message:
          "If your email exists in our system, you will receive reset instructions",
      });
    }

    // Generate reset token (valid for 1 hour)
    const resetToken = crypto.randomBytes(32).toString("hex");
    const resetTokenExpiry = new Date();
    resetTokenExpiry.setHours(resetTokenExpiry.getHours() + 1);

    // Store reset token in database
    await prisma.refreshToken.create({
      data: {
        userId: user.id,
        token: resetToken,
        expiresAt: resetTokenExpiry,
        ipAddress: req.ip || req.socket.remoteAddress || null,
        userAgent: req.get("User-Agent") || null,
      },
    });

    // TODO: Send email with nodemailer
    // const resetUrl = `${process.env.FRONTEND_URL}/auth/reset-password?token=${resetToken}`;
    // await sendPasswordResetEmail(user.email, resetUrl);

    console.log(`[DEV] Password reset token for ${user.email}: ${resetToken}`);
    console.log(
      `[DEV] Reset link: http://localhost:3000/auth/reset-password?token=${resetToken}`
    );

    return res.json({
      result: true,
      message:
        "If your email exists in our system, you will receive reset instructions",
      // REMOVE IN PRODUCTION - Only for development
      devToken: process.env.NODE_ENV === "development" ? resetToken : undefined,
    });
  } catch (error: unknown) {
    console.error("Error in forgot password:", error);
    return res.status(500).json({
      result: false,
      error: "Server error processing request",
    });
  }
});

/**
 * @swagger
 * /auth/reset-password:
 *   post:
 *     summary: Reset password with token
 *     description: Reset user password using token from forgot-password email
 *     tags: [Authentication]
 *     requestBody:
 *       required: true
 *       content:
 *         application/json:
 *           schema:
 *             type: object
 *             required:
 *               - token
 *               - newPassword
 *             properties:
 *               token:
 *                 type: string
 *                 example: "abc123def456..."
 *               newPassword:
 *                 type: string
 *                 format: password
 *                 minLength: 8
 *                 example: "NewP@ssw0rd"
 *     responses:
 *       200:
 *         description: Password reset successful
 *       400:
 *         description: Invalid token or weak password
 *       401:
 *         description: Expired or invalid token
 *       500:
 *         description: Server error
 */
router.post("/reset-password", async (req: Request, res: Response) => {
  try {
    const { token, newPassword } = req.body;

    if (!token || !newPassword) {
      return res.status(400).json({
        result: false,
        error: "Token and new password are required",
      });
    }

    // Validate password strength
    const passwordCheck = checkPasswordStandard(newPassword);
    if (!passwordCheck.result) {
      return res.status(400).json(passwordCheck);
    }

    // Find reset token
    const resetToken = await prisma.refreshToken.findUnique({
      where: { token },
      include: { user: true },
    });

    if (!resetToken) {
      return res.status(401).json({
        result: false,
        error: "Invalid or expired reset token",
      });
    }

    // Check if token expired
    if (resetToken.expiresAt < new Date()) {
      await prisma.refreshToken.delete({
        where: { id: resetToken.id },
      });

      return res.status(401).json({
        result: false,
        error: "Reset token has expired. Please request a new one.",
      });
    }

    // Check if token is revoked
    if (resetToken.isRevoked) {
      return res.status(401).json({
        result: false,
        error: "This reset token has already been used",
      });
    }

    // Hash new password
    const hashedPassword = await bcrypt.hash(newPassword, 10);

    // Update user password
    await prisma.user.update({
      where: { id: resetToken.userId },
      data: { passwordHash: hashedPassword },
    });

    // Revoke the reset token (mark as used)
    await prisma.refreshToken.update({
      where: { id: resetToken.id },
      data: { isRevoked: true },
    });

    // Optionally: Revoke all existing refresh tokens for this user (logout from all devices)
    await prisma.refreshToken.updateMany({
      where: {
        userId: resetToken.userId,
        isRevoked: false,
        id: { not: resetToken.id },
      },
      data: { isRevoked: true },
    });

    return res.json({
      result: true,
      message:
        "Password reset successful. Please login with your new password.",
    });
  } catch (error: unknown) {
    console.error("Error resetting password:", error);
    return res.status(500).json({
      result: false,
      error: "Server error processing password reset",
    });
  }
});

export default router;
