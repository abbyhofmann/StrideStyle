import express from "express";
import cors from "cors";
import outfitRoutes from "./routes/outfits";
import clothingRoutes from "./routes/clothing";
import mongoose from "mongoose";
import { requireAuth, AuthRequest } from "./middleware/requireAuth";

const app = express();

app.use(cors());
app.use(express.json());

app.get("/health", (_, res) => res.send("OK"));

app.use("/outfits", outfitRoutes);
app.use("/clothing", clothingRoutes);

// TODO - remove, this is temporary to test db connection: visit http://localhost:4000/db-test
app.get("/db-test", async (_, res) => {
  const status = mongoose.connection.readyState;
  res.json({ mongoState: status });
});

app.get("/auth-test", requireAuth, (req: AuthRequest, res) => {
  res.json({
    message: "Authenticated",
    userId: req.userId,
  });
});

export default app;
