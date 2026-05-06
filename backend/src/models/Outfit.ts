import { Schema, model } from "mongoose";

const ActivitySchema = new Schema(
  {
    type: {
      type: String,
      enum: ["run", "walk", "hike", "ski", "cycle", "gym", "other"],
      required: true,
    },
    distanceMiles: {
      type: Number,
      default: null,
    },
    durationMinutes: {
      type: Number,
      default: null,
    },
    effort: {
      type: String,
      enum: ["easy", "moderate", "hard"],
      default: null,
    },
    descriptiveTitle: {
      type: String,
      maxlength: 50,
      required: true,
    },
  },
  { _id: false }
);

const RatingSchema = new Schema(
  {
    stars: {
      type: Number,
      min: 1,
      max: 5,
      required: true,
    },
    temperatureComfort: {
      type: String,
      enum: ["too_cold", "just_right", "too_hot"],
      required: true,
    },
    comment: {
      type: String,
      maxlength: 500,
    },
  },
  { _id: false }
);

const LocationSchema = new Schema(
  {
    name: String,
    coordinates: {
      type: {
        type: String,
        enum: ["Point"],
        default: "Point",
      },
      coordinates: {
        type: [Number],
        required: true,
      },
    },
  },
  { _id: false }
);

const OutfitSchema = new Schema(
  {
    userId: { type: String, required: true },
    clothing: {
      tops: [{ type: Schema.Types.ObjectId, ref: "ClothingItem" }],
      bottoms: [{ type: Schema.Types.ObjectId, ref: "ClothingItem" }],
      shoes: [{ type: Schema.Types.ObjectId, ref: "ClothingItem" }],
      outerwear: [{ type: Schema.Types.ObjectId, ref: "ClothingItem" }],
      accessories: [{ type: Schema.Types.ObjectId, ref: "ClothingItem" }],
    },
    activity: { type: ActivitySchema, required: true },
    dateWorn: Date,
    location: { type: LocationSchema, required: true },
    weather: {
      temperatureF: Number,
      windMph: Number,
      conditions: String,
    },
    rating: RatingSchema,
    photoUrl: String,
  },
  { timestamps: true }
);

OutfitSchema.index({ "location.coordinates": "2dsphere" });

export default model("Outfit", OutfitSchema);
