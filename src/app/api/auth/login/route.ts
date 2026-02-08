import { NextResponse } from "next/server";
import { loginUser } from "@/services/auth.service";
import { loginSchema } from "@/schemas/auth.schema";

export async function POST(req: Request) {
  try {
    const body = await req.json();
    const validated = loginSchema.parse(body);

    const result = await loginUser(validated.email, validated.password);

    return NextResponse.json(result);
  } catch (err: any) {
    return NextResponse.json({ error: err.message }, { status: 400 });
  }
}
