import prisma from "../../shared/database/prisma";
import { CreateUserDto, UpdateUserDto } from "./user.dto";

export class UserRepository {
  async create(data: CreateUserDto) {
    return prisma.user.create({ data });
  }

  async findAll() {
    return prisma.user.findMany({ orderBy: { createdAt: "desc" } });
  }

  async findById(id: number) {
    return prisma.user.findUnique({ where: { id } });
  }

  async findByEmail(email: string) {
    return prisma.user.findUnique({ where: { email } });
  }

  async update(id: number, data: UpdateUserDto) {
    return prisma.user.update({ where: { id }, data });
  }

  async delete(id: number) {
    return prisma.user.delete({ where: { id } });
  }
}
