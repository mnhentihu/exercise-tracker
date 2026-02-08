import prisma from "@/lib/prisma";

export const UserRepo = {
  findByEmail(email: string) {
    return prisma.user.findUnique({ where: { email } });
  },

  create(data: any) {
    return prisma.user.create({ data });
  },

  findById(id: number) {
    return prisma.user.findUnique({ where: { id } });
  },
};
