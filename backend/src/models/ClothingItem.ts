import { Schema, model } from "mongoose";

const ClothingItemSchema = new Schema({
  userId: { type: String, required: true },
  category: { type: String, required: true },
  brand: String,
  model: String,
  imageUrl: String,
  tags: [String],
  createdAt: { type: Date, default: Date.now },
});

export default model("ClothingItem", ClothingItemSchema);
