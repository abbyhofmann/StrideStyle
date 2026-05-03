import { Schema, model } from "mongoose";

const ClothingItemSchema = new Schema({
  userId: { type: String, required: true },
  category: { type: String, enum: ["top", "bottom", "shoe", "outerwear", "accessory"], required: true },
  brand: String,
  model: String,
  imageUrl: String,
  tags: [String],
}, { timestamps: true });

export default model("ClothingItem", ClothingItemSchema);
