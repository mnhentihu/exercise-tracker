import prisma from "@/lib/prisma";

export const planRepository = {
  create(data: { userId: number; name: string; notes?: string }) {
    return prisma.workoutPlan.create({ data });
  },

  findByUser(userId: number) {
    return prisma.workoutPlan.findMany({
      where: { userId },
      orderBy: { createdAt: "desc" },
    });
  },

  findById(id: number, userId: number) {
    return prisma.workoutPlan.findFirst({
      where: { id, userId },
    });
  },

  update(id: number, data: { name?: string; notes?: string }) {
    return prisma.workoutPlan.update({
      where: { id },
      data,
    });
  },

  delte(id: number) {
    return prisma.workoutPlan.delete({
      where: { id },
    });
  },
};
