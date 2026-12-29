import { fileURLToPath } from "node:url";
import { defineConfig } from "vitest/config";

const path = (relative: string) => fileURLToPath(new URL(relative, import.meta.url));

export default defineConfig({
  resolve: {
    alias: {
      "@": path("./src"),
      // Throws outside Next.js by design.
      "server-only": path("./tests/empty.ts"),
    },
  },
  test: { include: ["tests/**/*.test.ts"] },
});
