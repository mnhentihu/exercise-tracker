import { z } from "zod";

export const createPlanSchema = z.object({
  name: z.string().min(1),
  notes: z.string().optional(),
});

export const updatePlanSchema = createPlanSchema.partial();
