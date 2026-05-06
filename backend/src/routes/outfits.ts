import { Router } from "express";
import Outfit from "../models/Outfit";
import { requireAuth, AuthRequest } from "../middleware/requireAuth";

console.log("✅ outfits routes loaded"); // TODO - remove
const router = Router();

router.post("/", requireAuth, async (req: AuthRequest, res) => {
  try {
    // Helpful when debugging mismatched schema vs request shape. todo - remove
    const activityPath: any = (Outfit as any).schema?.path?.("activity");
    console.log("Outfit.activity schema instance:", activityPath?.instance);

    let outfit = await Outfit.create({
      ...req.body,
      userId: req.userId,
    });
    outfit = await outfit.populate([
      "clothing.tops",
      "clothing.bottoms",
      "clothing.shoes",
      "clothing.outerwear",
      "clothing.accessories",
    ]);
    res.json(outfit);
  } catch (err: any) {
    // Avoid crashing the dev server (which shows up as "socket hang up" in Postman).
    console.error("Create outfit failed:", err);
    res.status(400).json({
      message: "Create outfit failed",
      error: err?.message ?? String(err),
      details: err?.errors ?? undefined,
    });
  }
});

router.get("/me", requireAuth, async (req: AuthRequest, res) => {
  const outfits = await Outfit.find({ userId: req.userId })
  .populate("clothing.tops")
  .populate("clothing.bottoms")
  .populate("clothing.shoes")
  .populate("clothing.outerwear")
  .populate("clothing.accessories")
  .sort({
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
