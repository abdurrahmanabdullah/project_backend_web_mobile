import "server-only";
import { ApiError } from "./api";

/** Turns an API failure into a value. Redirects and bugs still throw. */
export async function attempt<T>(
  run: () => Promise<T>,
): Promise<{ data: T; error?: never } | { data?: never; error: ApiError }> {
  try {
    return { data: await run() };
  } catch (error) {
    if (error instanceof ApiError) return { error };
    throw error;
  }
}
