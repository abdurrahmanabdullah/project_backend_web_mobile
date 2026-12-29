import "server-only";
import { PAGE_SIZE } from "@/lib/config";
import type { Field } from "@/lib/forms";
import { authApi } from "@/lib/session";
import { resourcePath, type BaseRow, type Resource } from "./types";

const BATCH = 200;
/** Upper limit for searches, so one request can never load a whole huge table. */
const MAX_SCAN = 2000;

export type Page = { rows: BaseRow[]; page: number; hasNext: boolean };

const fetchRows = (resource: Resource, page: number, limit: number) =>
  authApi<BaseRow[]>(resourcePath(resource), { body: { page, limit } });

/** The API has no search or "get by id", so walk the list in batches. */
async function* scan(resource: Resource) {
  for (let page = 1; page * BATCH <= MAX_SCAN; page++) {
    const rows = await fetchRows(resource, page, BATCH);
    yield* rows;
    if (rows.length < BATCH) return;
  }
}

export async function listRows(resource: Resource, page: number, search: string): Promise<Page> {
  if (!search) {
    const rows = await fetchRows(resource, page, PAGE_SIZE);
    return { rows, page, hasNext: rows.length === PAGE_SIZE };
  }
  const needle = search.toLowerCase();
  const start = (page - 1) * PAGE_SIZE;
  const matches: BaseRow[] = [];
  for await (const row of scan(resource)) {
    if (!resource.searchText(row).toLowerCase().includes(needle)) continue;
    matches.push(row);
    if (matches.length > start + PAGE_SIZE) break;
  }
  return {
    rows: matches.slice(start, start + PAGE_SIZE),
    page,
    hasNext: matches.length > start + PAGE_SIZE,
  };
}

/**
 * Finds a record in the list. GET /admin/<slug>/edit/:id is not usable: the
 * backend ignores the id there and always returns the first record.
 */
export async function findRow(resource: Resource, id: string): Promise<BaseRow | undefined> {
  for await (const row of scan(resource)) if (row.id === id) return row;
}

/** The form's fields, with the choices of select inputs filled in. */
export async function loadFields(resource: Resource): Promise<Field[]> {
  const { fields = [], options = {} } = resource.form ?? {};
  return Promise.all(
    fields.map(async (field) => {
      const path = options[field.name];
      if (!path) return field;
      const items = await authApi<{ id: string; name: string }[]>(path);
      return { ...field, options: items.map((i) => ({ value: i.id, label: i.name })) };
    }),
  );
}
