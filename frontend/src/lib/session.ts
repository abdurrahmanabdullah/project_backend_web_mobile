import "server-only";
import { cookies } from "next/headers";
import { redirect } from "next/navigation";
import { cache } from "react";
import { api, ApiError } from "./api";
import { SESSION_COOKIE } from "./session-cookie";
import type { Role, User } from "./types";

/** The backend's access token is valid for one day. */
const MAX_AGE_SECONDS = 60 * 60 * 24;

export async function createSession(token: string) {
  (await cookies()).set(SESSION_COOKIE, token, {
    httpOnly: true,
    sameSite: "lax",
    secure: process.env.NODE_ENV === "production",
    path: "/",
    maxAge: MAX_AGE_SECONDS,
  });
}

export async function getToken() {
  return (await cookies()).get(SESSION_COOKIE)?.value;
}

export async function deleteSession() {
  (await cookies()).delete(SESSION_COOKIE);
}

/** API call as the signed-in user. Ends the session when the token is rejected. */
export async function authApi<T>(
  path: string,
  options: Omit<Parameters<typeof api>[1] & object, "token"> = {},
): Promise<T> {
  const token = await getToken();
  if (!token) redirect("/login");
  try {
    return await api<T>(path, { ...options, token });
  } catch (error) {
    if (error instanceof ApiError && error.status === 401) redirect("/session-expired");
    throw error;
  }
}

/** The signed-in user, fetched at most once per request. */
export const getCurrentUser = cache(async (): Promise<User> => {
  const user = await authApi<User>("/auth/me");
  // The API returns the whole database row; keep only what the UI needs.
  return {
    id: user.id,
    name: user.name,
    email: user.email,
    phone: user.phone ?? null,
    image: user.image ?? null,
    role: user.role,
  };
});

/** Every protected page and action calls this: hiding a link protects nothing. */
export async function requireRole(role: Role): Promise<User> {
  const user = await getCurrentUser();
  if (user.role !== role) redirect("/");
  return user;
}
