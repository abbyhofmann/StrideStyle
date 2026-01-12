import { Schema, model } from "mongoose";

const OutfitSchema = new Schema({
  userId: { type: String, required: true },

  clothing: {
    top: String,
    bottom: String,
    shoe: String,
    outerwear: String,
    accessories: [String],
  },

  activity: {
    type: String,
    distanceMiles: Number,
    durationMinutes: Number,
  },

  dateWorn: Date,
  location: {
    name: String,
    coordinates: {
      type: { type: String, default: "Point" },
      coordinates: [Number],
    },
  },

  weather: Object,
  rating: Object,
  photoUrl: String,
});

OutfitSchema.index({ "location.coordinates": "2dsphere" });

export default model("Outfit", OutfitSchema);
