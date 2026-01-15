import { Router, Request, Response } from "express";
import { authMiddleware } from "../middlewares/authMiddleware";
import { requireAdmin } from "../middlewares/requireAdmin";

const router = Router();

// Route TEST admin
router.get(
  "/admin-test",
  authMiddleware,
  requireAdmin,
  (req: Request, res: Response) => {
    return res.status(200).json({
      result: true,
      message: " Admin access granted",
      userId: req.userId,
    });
  }
);

export default router;
