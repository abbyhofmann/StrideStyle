import { Router } from "express";
import Outfit from "../models/Outfit";
import { requireAuth, AuthRequest } from "../middleware/requireAuth";

const router = Router();

router.post("/", requireAuth, async (req: AuthRequest, res) => {
  const outfit = await Outfit.create({
    ...req.body,
    userId: req.userId,
  });
  res.json(outfit);
});

router.get("/me", requireAuth, async (req: AuthRequest, res) => {
  const outfits = await Outfit.find({ userId: req.userId }).sort({
    dateWorn: -1,
  });
  res.json(outfits);
});

// TODO - temp, remove
router.get("/test", requireAuth, (req: AuthRequest, res) => {
  res.json({
    message: "Outfits route working",
    userId: req.userId,
  });
});

export default router;
