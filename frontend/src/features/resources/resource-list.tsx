import { Plus, Search } from "lucide-react";
import Form from "next/form";
import { notFound } from "next/navigation";
import { ButtonLink, buttonClass } from "@/components/ui/button";
import { inputClass } from "@/components/ui/action-form";
import { ApiNotice } from "@/components/ui/notice";
import { PageHeader } from "@/components/ui/page-header";
import { DataTable } from "@/components/ui/table";
import { attempt } from "@/lib/result";
import { requireRole } from "@/lib/session";
import type { Role } from "@/lib/types";
import { listRows } from "./data";
import { Pagination } from "./pagination";
import { findResource } from "./registry";
import { RowActions } from "./row-actions";
import { resourcePath } from "./types";

type Props = {
  area: Role;
  params: Promise<{ resource: string }>;
  searchParams: Promise<Record<string, string | string[] | undefined>>;
};

export async function ResourceList({ area, params, searchParams }: Props) {
  const resource = findResource(area, (await params).resource);
  if (!resource) notFound();
  await requireRole(area);

  const query = await searchParams;
  const search = typeof query.search === "string" ? query.search.trim() : "";
  const page = Math.max(1, Math.trunc(Number(query.page)) || 1);
  const { data, error } = await attempt(() => listRows(resource, page, search));

  const path = resourcePath(resource);
  const hasActions = Boolean(resource.form || resource.canDelete);
  const columns = hasActions
    ? [
        ...resource.columns,
        {
          label: "Actions",
          cell: (row: { id: string }) => (
            <RowActions
              slug={resource.slug}
              id={row.id}
              editHref={resource.form && `${path}/edit/${row.id}`}
              canDelete={resource.canDelete}
            />
          ),
        },
      ]
    : resource.columns;

  return (
    <>
      <PageHeader title={resource.title}>
        {resource.form && (
          <ButtonLink href={`${path}/create`}>
            <Plus className="size-4" /> Add new
          </ButtonLink>
        )}
      </PageHeader>
      <Form action={path} className="flex max-w-md gap-2" role="search">
        <input
          key={search}
          type="search"
          name="search"
          defaultValue={search}
          placeholder="Search"
          aria-label={`Search ${resource.title}`}
          className={inputClass}
        />
        <button className={buttonClass()}>
          <Search className="size-4" /> Search
        </button>
      </Form>
      {error ? (
        <ApiNotice error={error} endpoint={`GET ${path}`} />
      ) : (
        <div className="space-y-4">
          <DataTable
            columns={columns}
            rows={data.rows}
            empty={search ? `Nothing matches "${search}".` : "No records found."}
          />
          <Pagination path={path} search={search} page={data.page} hasNext={data.hasNext} />
        </div>
      )}
    </>
  );
}
