"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { parseForm, type FormState } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import { applyLateFields } from "./fields";

export async function applyLate(_state: FormState, formData: FormData): Promise<FormState> {
  await requireRole("user");
  const form = parseForm(applyLateFields, formData);
  if (!form.ok) return form.state;
  const { error } = await attempt(() => authApi("/user/apply-late", { method: "POST", body: form.values }));
  if (error) {
    const missing = error.status === 404;
    return {
      error: missing ? "Late applications are not available yet: the backend has no endpoint for them." : error.message,
      values: form.values,
    };
  }
  revalidatePath("/user/late-applications");
  redirect("/user/late-applications");
}
