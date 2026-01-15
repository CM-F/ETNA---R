import { Request, Response, NextFunction } from "express";
import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

export async function requireGuest(
  req: Request,
  res: Response,
  next: NextFunction
) {
  try {
    const userId = req.userId;

    if (!userId) {
      return res
        .status(401)
        .json({ result: false, error: "Authentication required." });
    }

    const user = await prisma.user.findUnique({
      where: { id: userId },
      select: { isGuest: true },
    });

    if (!user || user.isGuest !== true) {
      return res.status(403).json({
        result: false,
        error: "Guest role required",
      });
    }

    next();
  } catch (error) {
    console.error("requireGuest error:", error);
    return res.status(500).json({
      result: false,
      error: "Server error",
    });
  }
}
