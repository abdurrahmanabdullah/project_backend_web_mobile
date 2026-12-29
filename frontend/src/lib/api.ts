import "server-only";
import { request as httpRequest } from "node:http";
import { request as httpsRequest } from "node:https";

export class ApiError extends Error {
  constructor(
    readonly status: number,
    message: string,
  ) {
    super(message);
    this.name = "ApiError";
  }
}

type Options = {
  method?: "GET" | "POST" | "PUT" | "DELETE";
  body?: unknown;
  token?: string;
};

const TIMEOUT_MS = 15_000;

/**
 * The only place that talks to the backend.
 *
 * Uses node:http instead of fetch because the backend's list endpoints read
 * `page` and `limit` from the body of a GET request, which fetch refuses to send.
 */
export async function api<T>(
  path: string,
  { method = "GET", body, token }: Options = {},
): Promise<T> {
  const url = new URL(`${process.env.API_URL ?? "http://localhost:3500/api"}${path}`);
  const payload = body === undefined ? undefined : JSON.stringify(body);
  const send = url.protocol === "https:" ? httpsRequest : httpRequest;

  const { status, text } = await new Promise<{ status: number; text: string }>(
    (resolve, reject) => {
      const req = send(
        url,
        {
          method,
          timeout: TIMEOUT_MS,
          headers: {
            Accept: "application/json",
            ...(payload !== undefined && {
              "Content-Type": "application/json",
              "Content-Length": Buffer.byteLength(payload),
            }),
            ...(token && { Authorization: `Bearer ${token}` }),
          },
        },
        (res) => {
          const chunks: Buffer[] = [];
          res.on("data", (chunk: Buffer) => chunks.push(chunk));
          res.on("error", reject);
          res.on("end", () =>
            resolve({
              status: res.statusCode ?? 0,
              text: Buffer.concat(chunks).toString("utf8"),
            }),
          );
        },
      );
      req.on("timeout", () => req.destroy(new Error("timeout")));
      req.on("error", reject);
      req.end(payload);
    },
  ).catch((error: unknown) => {
    console.error(`API ${method} ${path} failed:`, error);
    throw new ApiError(0, "Cannot reach the server. Please try again later.");
  });

  const data = parse(text);
  if (status >= 400) throw new ApiError(status, messageFrom(data));
  return data as T;
}

function parse(text: string): unknown {
  try {
    return text ? JSON.parse(text) : null;
  } catch {
    return null;
  }
}

/** NestJS sends `message` as a string, or as a list for validation errors. */
function messageFrom(data: unknown): string {
  const message = (data as { message?: unknown } | null)?.message;
  if (Array.isArray(message)) return message.join(", ");
  return typeof message === "string" ? message : "Something went wrong.";
}
