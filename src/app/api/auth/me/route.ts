import { getUserFromRequest } from "@/middleware/auth.middleware";
import { UserRepo } from "@/repositories/user.repo";
import { NextResponse } from "next/server";

export async function GET(req: Request) {
  try {
    const payload: any = getUserFromRequest(req);

    const user = await UserRepo.findById(payload.userId);

    return NextResponse.json(user);
  } catch (err: any) {
    return NextResponse.json({ error: err.message }, { status: 400 });
  }
}
