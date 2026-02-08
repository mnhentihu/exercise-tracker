import { verifyToken } from "@/lib/jwt";

export function getUserFromRequest(req: Request) {
  const auth = req.headers.get("authorization");

  if (!auth) throw new Error("No Token");

  const token = auth.split(" ")[1];

  return verifyToken(token);
}
