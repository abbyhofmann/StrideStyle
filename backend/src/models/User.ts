import mongoose from "mongoose";

const UserSchema = new mongoose.Schema(
  {
    firebaseUid: {
      type: String,
      required: true,
      unique: true,
      index: true
    },

    username: {
      type: String,
      required: true,
      unique: true
    },

    displayName: {
      type: String
    },

    bio: {
      type: String,
      default: ""
    },

    profilePicture: {
      type: String
    },

    location: {
      city: String,
      state: String,
      country: String
    },

    followersCount: {
      type: Number,
      default: 0
    },

    followingCount: {
      type: Number,
      default: 0
    }
  },
  { timestamps: true }
);

export default mongoose.model("User", UserSchema);
