import { UserRepo } from "@/repositories/user.repo";
import { hashPassword, comparePassword } from "@/lib/hash";
import { signToken } from "@/lib/jwt";

export async function registerUser(data: any) {
  const existing = await UserRepo.findByEmail(data.email);
  if (existing) throw new Error("Email already exist");

  const hashed = await hashPassword(data.password);

  return UserRepo.create({
    ...data,
    password: hashed,
    profilePict: "/user.png",
  });
}

export async function loginUser(email: string, password: string) {
  const user = await UserRepo.findByEmail(email);
  if (!user) throw new Error("User not found!");

  const match = await comparePassword(password, user.password);
  if (!match) throw new Error("Wrong password");

  const token = signToken({ userId: user.id });

  return { token, user };
}
