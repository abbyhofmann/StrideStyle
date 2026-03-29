import { Router } from "express";
import { requireAuth, AuthRequest } from "../middleware/requireAuth";
import ClothingItem from "../models/ClothingItem";

const router = Router();

router.post("/", requireAuth, async (req: AuthRequest, res) => {
  const item = await ClothingItem.create({
    ...req.body,
    userId: req.userId,
  });
  res.json(item);
});

router.get("/me", requireAuth, async (req: AuthRequest, res) => {
  const clothingItems = await ClothingItem.find({ userId: req.userId });
  res.json(clothingItems);
});

export default router;
