import { NextResponse } from "next/server";
import { registerUser } from "@/services/auth.service";
import { registerSchema } from "@/schemas/auth.schema";

export async function POST(req: Request) {
  try {
    const body = await req.json();

    const validated = registerSchema.parse(body);

    const user = await registerUser(validated);

    return NextResponse.json(user);
  } catch (err: any) {
    return NextResponse.json({ error: err.message }, { status: 400 });
  }
}
