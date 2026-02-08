import { z } from "zod";

export const registerSchema = z.object({
  firstName: z.string().min(3, "First name minimal 3 karakter"),
  lastName: z.string().min(2, "Last name minimal 2 karakter"),
  email: z.string().email(),
  password: z.string().min(8, "Password minimal 6 karakter"),
  profilePict: z.string(),
});

export const loginSchema = z.object({
  email: z.string().email(),
  password: z.string().min(6),
});
