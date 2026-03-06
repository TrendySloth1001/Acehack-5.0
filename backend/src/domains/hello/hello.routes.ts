import { Router } from "express";
import { HelloController } from "./hello.controller";

const router = Router();
const controller = new HelloController();

router.get("/", controller.getHello);

export { router as helloRoutes };
