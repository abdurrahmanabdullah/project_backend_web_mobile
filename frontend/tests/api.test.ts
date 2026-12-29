import { createServer, type Server } from "node:http";
import type { AddressInfo } from "node:net";
import { afterAll, beforeAll, expect, it, vi } from "vitest";
import { api, ApiError } from "@/lib/api";

let server: Server;

beforeAll(async () => {
  server = createServer((req, res) => {
    let body = "";
    req.on("data", (chunk) => (body += chunk));
    req.on("end", () => {
      if (req.url === "/api/invalid") {
        res.writeHead(400).end(JSON.stringify({ message: ["a is wrong", "b is wrong"] }));
      } else {
        res.end(JSON.stringify({ method: req.method, body, auth: req.headers.authorization }));
      }
    });
  });
  await new Promise<void>((resolve) => server.listen(0, "127.0.0.1", resolve));
  vi.stubEnv("API_URL", `http://127.0.0.1:${(server.address() as AddressInfo).port}/api`);
});

afterAll(() => {
  server.close();
  vi.unstubAllEnvs();
});

it("sends a JSON body with GET, which the list endpoints need", async () => {
  expect(await api("/list", { body: { page: 2, limit: 10 }, token: "t" })).toEqual({
    method: "GET",
    body: '{"page":2,"limit":10}',
    auth: "Bearer t",
  });
});

it("joins validation messages into one error", async () => {
  await expect(api("/invalid")).rejects.toEqual(new ApiError(400, "a is wrong, b is wrong"));
});

it("hides connection details from the user", async () => {
  vi.spyOn(console, "error").mockImplementation(() => {});
  vi.stubEnv("API_URL", "http://127.0.0.1:1/api");
  await expect(api("/x")).rejects.toMatchObject({ status: 0, message: /Cannot reach the server/ });
});
