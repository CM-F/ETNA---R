import { Request, Response, NextFunction } from "express";
import { PrismaClient } from "@prisma/client";

const prisma = new PrismaClient();

export async function requireHost(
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
      select: { isHost: true },
    });

    if (!user || user.isHost !== true) {
      return res.status(403).json({
        result: false,
        error: "Host role required",
      });
    }

    next();
  } catch (error) {
    console.error("requireHost error:", error);
    return res.status(500).json({
      result: false,
      error: "Server error",
    });
  }
}
