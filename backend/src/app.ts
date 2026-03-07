import express from "express";
import cors from "cors";
import { globalErrorHandler } from "./shared/middleware/errorHandler";
import { helloRoutes } from "./domains/hello/hello.routes";
import { userRoutes } from "./domains/user/user.routes";

const app = express();

// --- Global Middleware ---
app.use(cors());
app.use(express.json());

// --- Domain Routes ---
import { validateToken } from "./shared/middleware/auth";

app.use("/api/hello", validateToken, helloRoutes);
app.use("/api/users", validateToken, userRoutes);

// --- Health Check ---
app.get("/health", (_req, res) => {
  res.json({ status: "ok", timestamp: new Date().toISOString() });
});

// --- Global Error Handler ---
app.use(globalErrorHandler);

export default app;
