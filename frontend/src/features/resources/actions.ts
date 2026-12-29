"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { parseForm, type FormState } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import { findResource } from "./registry";
import { resourcePath } from "./types";

const UUID = /^[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}$/i;

// Arguments come from the browser, so they are checked again here.

export async function saveResource(
  slug: string,
  id: string | null,
  _state: FormState,
  formData: FormData,
): Promise<FormState> {
  await requireRole("admin");
  const resource = findResource("admin", slug);
  if (!resource?.form || (id !== null && !UUID.test(id))) return { error: "Record not found." };

  const form = parseForm(resource.form.fields, formData);
  if (!form.ok) return form.state;

  const path = resourcePath(resource);
  const { error } = await attempt(() =>
    id === null
      ? authApi(resource.form?.createPath ?? `${path}/create`, { method: "POST", body: form.values })
      : authApi(`${path}/edit/${id}`, { method: "PUT", body: form.values }),
  );
  if (error) return { error: error.message, values: form.values };

  revalidatePath(path);
  redirect(path);
}

export async function deleteResource(slug: string, id: string): Promise<FormState> {
  await requireRole("admin");
  const resource = findResource("admin", slug);
  if (!resource?.canDelete || !UUID.test(id)) return { error: "Record not found." };

  const path = resourcePath(resource);
  const { error } = await attempt(() => authApi(`${path}/${id}`, { method: "DELETE" }));
  if (error) return { error: error.message };

  revalidatePath(path);
  return { success: "Deleted." };
}
