import { NextResponse, type NextRequest } from "next/server";
import { SESSION_COOKIE } from "@/lib/session-cookie";

/** Pages cannot delete cookies while rendering, so a rejected token ends up here. */
export function GET(request: NextRequest) {
  const response = NextResponse.redirect(new URL("/login?notice=expired", request.url));
  response.cookies.delete(SESSION_COOKIE);
  return response;
}
