import { Request, Response, NextFunction } from "express";
import { UserService } from "./user.service";
import { asyncHandler } from "../../shared/utils/asyncHandler";

export class UserController {
  private userService: UserService;

  constructor() {
    this.userService = new UserService();
  }

  create = asyncHandler(async (req: Request, res: Response, _next: NextFunction) => {
    const user = await this.userService.create(req.body);
    res.status(201).json({ success: true, data: user });
  });

  findAll = asyncHandler(async (_req: Request, res: Response, _next: NextFunction) => {
    const users = await this.userService.findAll();
    res.json({ success: true, data: users });
  });

  findById = asyncHandler(async (req: Request, res: Response, _next: NextFunction) => {
    const user = await this.userService.findById(Number(req.params.id));
    res.json({ success: true, data: user });
  });

  update = asyncHandler(async (req: Request, res: Response, _next: NextFunction) => {
    const user = await this.userService.update(Number(req.params.id), req.body);
    res.json({ success: true, data: user });
  });

  delete = asyncHandler(async (req: Request, res: Response, _next: NextFunction) => {
    await this.userService.delete(Number(req.params.id));
    res.json({ success: true, message: "User deleted" });
  });
}
