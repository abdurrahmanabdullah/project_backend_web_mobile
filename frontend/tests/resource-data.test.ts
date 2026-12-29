import { beforeEach, expect, it, vi } from "vitest";
import { authApi } from "@/lib/session";
import { findRow, listRows } from "@/features/resources/data";
import { findResource } from "@/features/resources/registry";

vi.mock("@/lib/session", () => ({ authApi: vi.fn() }));

const departments = findResource("admin", "departments")!;
const all = Array.from({ length: 405 }, (_, i) => ({ id: `id-${i}`, name: `Team ${i}` }));

beforeEach(() => {
  vi.mocked(authApi).mockReset();
  vi.mocked(authApi).mockImplementation(async (_path, options) => {
    const { page, limit } = options?.body as { page: number; limit: number };
    return all.slice((page - 1) * limit, page * limit);
  });
});

it("loads only one page when not searching", async () => {
  const result = await listRows(departments, 2, "");
  expect(result.rows.map((r) => r.id)).toEqual(all.slice(10, 20).map((r) => r.id));
  expect(result.hasNext).toBe(true);
  expect(authApi).toHaveBeenCalledTimes(1);
});

it("searches past the first batch and pages the matches", async () => {
  expect((await listRows(departments, 1, "TEAM 404")).rows).toEqual([all[404]]);
  const second = await listRows(departments, 2, "team 40"); // 40, 400-404
  expect(second).toMatchObject({ rows: [], hasNext: false });
});

it("finds the record that was asked for, not the first one", async () => {
  expect(await findRow(departments, "id-250")).toEqual(all[250]);
  expect(await findRow(departments, "missing")).toBeUndefined();
});
