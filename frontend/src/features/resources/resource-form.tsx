import { notFound } from "next/navigation";
import { ActionForm } from "@/components/ui/action-form";
import { FormCard } from "@/components/ui/card";
import { ApiNotice } from "@/components/ui/notice";
import type { Values } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { requireRole } from "@/lib/session";
import { saveResource } from "./actions";
import { findRow, loadFields } from "./data";
import { findResource } from "./registry";
import { resourcePath, type BaseRow } from "./types";

type Props = { params: Promise<{ resource: string; id?: string }> };

/** Create form, or edit form when the route has an id. */
export async function ResourceForm({ params }: Props) {
  const { resource: slug, id } = await params;
  const resource = findResource("admin", slug);
  if (!resource?.form) notFound();
  await requireRole("admin");

  const { data, error } = await attempt(() =>
    Promise.all([loadFields(resource), id ? findRow(resource, id) : undefined]),
  );
  if (error) return <ApiNotice error={error} endpoint={`GET ${resourcePath(resource)}`} />;

  const [fields, row] = data;
  if (id && !row) notFound();

  return (
    <FormCard title={`${id ? "Edit" : "Create"} ${resource.singular}`}>
      <ActionForm
        fields={fields}
        action={saveResource.bind(null, slug, id ?? null)}
        submitLabel={id ? "Save" : "Create"}
        values={row && toValues(row)}
        cancelHref={resourcePath(resource)}
      />
    </FormCard>
  );

  function toValues(record: BaseRow): Values {
    const source = record as Record<string, unknown>;
    return Object.fromEntries(fields.map((f) => [f.name, String(source[f.name] ?? "")]));
  }
}
