import type { ReactNode } from "react";
import type { Field } from "@/lib/forms";
import type { Role } from "@/lib/types";

export type BaseRow = { id: string };

export type Column<T> = {
  label: string;
  // Method syntax keeps Resource<Department> assignable to Resource<BaseRow>.
  cell(row: T): ReactNode;
};

export type Resource<T extends BaseRow = BaseRow> = {
  /** Which area it belongs to; also the role needed to open it. */
  area: Role;
  /** URL segment, the same in the browser and the API: /admin/<slug>. */
  slug: string;
  title: string;
  /** "department" -> "Create department". */
  singular: string;
  columns: Column<T>[];
  /** Text the search box looks through. */
  searchText(row: T): string;
  /** Present when records can be created and edited. */
  form?: {
    fields: Field[];
    /** Where to POST a new record. Defaults to <path>/create. */
    createPath?: string;
    /** Endpoints returning [{ id, name }] for select fields, by field name. */
    options?: Record<string, string>;
  };
  canDelete?: boolean;
};

export function defineResource<T extends BaseRow>(resource: Resource<T>): Resource<T> {
  return resource;
}

export const resourcePath = (resource: Pick<Resource, "area" | "slug">) =>
  `/${resource.area}/${resource.slug}`;
