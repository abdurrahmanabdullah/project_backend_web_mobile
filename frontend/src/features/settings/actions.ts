"use server";

import { revalidatePath } from "next/cache";
import { parseForm, type FormState } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import type { Settings } from "@/lib/types";
import { settingsFields } from "./fields";

export async function saveSettings(_state: FormState, formData: FormData): Promise<FormState> {
  await requireRole("admin");
  const form = parseForm(settingsFields, formData);
  if (!form.ok) return form.state;

  const { data: saved, error } = await attempt(async () => {
    await authApi("/admin/settings", { method: "POST", body: form.values });
    return authApi<Settings>("/admin/settings");
  });
  if (error) return { error: error.message, values: form.values };

  // The backend adds a new row on every save but reads the first one, so check
  // that the change really took effect before saying so.
  const applied = settingsFields.every(
    ({ name }) => (saved[name as keyof Settings] ?? "") === form.values[name],
  );
  if (!applied) {
    return {
      error: "The backend accepted the settings but still returns the old ones.",
      values: form.values,
    };
  }
  revalidatePath("/admin/settings");
  return { success: "Settings saved.", values: form.values };
}
