import { UserRepository } from "./user.repository";
import { AppError } from "../../shared/middleware/errorHandler";
import { CreateUserDto, UpdateUserDto } from "./user.dto";

export class UserService {
  private userRepo: UserRepository;

  constructor() {
    this.userRepo = new UserRepository();
  }

  async create(data: CreateUserDto) {
    const existing = await this.userRepo.findByEmail(data.email);
    if (existing) {
      throw new AppError("User with this email already exists", 409);
    }
    return this.userRepo.create(data);
  }

  async findAll() {
    return this.userRepo.findAll();
  }

  async findById(id: number) {
    const user = await this.userRepo.findById(id);
    if (!user) {
      throw new AppError("User not found", 404);
    }
    return user;
  }

  async update(id: number, data: UpdateUserDto) {
    await this.findById(id); // ensure exists
    return this.userRepo.update(id, data);
  }

  async delete(id: number) {
    await this.findById(id); // ensure exists
    return this.userRepo.delete(id);
  }
}
