"use server";

import { revalidatePath } from "next/cache";
import { parseForm, type FormState } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { authApi } from "@/lib/session";
import { profileFields } from "./fields";

export async function updateProfile(_state: FormState, formData: FormData): Promise<FormState> {
  const form = parseForm(profileFields, formData);
  if (!form.ok) return form.state;
  const { error } = await attempt(() => authApi("/users/me", { method: "PUT", body: form.values }));
  if (error) return { error: error.message, values: form.values };
  revalidatePath("/", "layout");
  return { success: "Profile updated.", values: form.values };
}
