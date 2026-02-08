import { planRepository } from "@/repositories/plan.repo";

export const planService = {
  async create(userId: number, data: any) {
    return planRepository.create({
      userId,
      ...data,
    });
  },

  async getUserPlans(userId: number) {
    return planRepository.findByUser(userId);
  },

  async getPlanDetail(id: number, userId: number) {
    const plan = await planRepository.findById(id, userId);

    if (!plan) {
      throw new Error("PLan tidank ditemukan");
    }

    return plan;
  },

  async updatePLan(id: number, userId: number, data: any) {
    await this.getPlanDetail(id, userId);
    return planRepository.update(id, data);
  },

  async deletePLan(id: number, userId: number) {
    await this.getPlanDetail(id, userId);
    return planRepository.delte(id);
  },
};
