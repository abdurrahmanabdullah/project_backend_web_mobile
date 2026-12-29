import { NextResponse, type NextRequest } from "next/server";
import { SESSION_COOKIE } from "@/lib/session-cookie";

/** Quick redirect for visitors without a session. The real checks are in requireRole. */
export function proxy(request: NextRequest) {
  const signedIn = request.cookies.has(SESSION_COOKIE);
  const isProtected = /^\/(admin|user)(\/|$)/.test(request.nextUrl.pathname);
  if (isProtected && !signedIn) return NextResponse.redirect(new URL("/login", request.url));
  if (!isProtected && signedIn) return NextResponse.redirect(new URL("/", request.url));
}

export const config = {
  matcher: ["/admin/:path*", "/user/:path*", "/login", "/register", "/forgot-password"],
};
