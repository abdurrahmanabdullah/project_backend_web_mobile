"use server";

import { redirect } from "next/navigation";
import { api } from "@/lib/api";
import { parseForm, withoutPasswords, type Field, type FormState } from "@/lib/forms";
import { attempt } from "@/lib/result";
import { createSession, deleteSession, getToken } from "@/lib/session";
import { forgotPasswordFields, loginFields, registerFields, resetPasswordFields } from "./fields";

/** Validates a public form and posts it to the API. */
async function submit<T>(path: string, fields: Field[], formData: FormData, extra?: object) {
  const form = parseForm(fields, formData);
  if (!form.ok) return { state: form.state };
  const { data, error } = await attempt(() =>
    api<T>(path, { method: "POST", body: { ...form.values, ...extra } }),
  );
  if (error) return { state: { error: error.message, values: withoutPasswords(fields, form.values) } };
  return { data };
}

export async function login(_state: FormState, formData: FormData): Promise<FormState> {
  const { state, data } = await submit<{ tokens: { accessToken: string } }>("/auth/login", loginFields, formData);
  if (state) return state;
  await createSession(data.tokens.accessToken);
  redirect("/");
}

export async function register(_state: FormState, formData: FormData): Promise<FormState> {
  const { state } = await submit("/auth/register", registerFields, formData, {
    // Only checked in the form: the API rejects it. Undefined values are not sent.
    password_confirmation: undefined,
  });
  if (state) return state;
  redirect("/login?notice=registered");
}

export async function forgotPassword(_state: FormState, formData: FormData): Promise<FormState> {
  const { state } = await submit("/auth/forgot-password", forgotPasswordFields, formData);
  return state ?? { success: "If your email is registered, you will receive reset instructions." };
}

export async function resetPassword(token: string, _state: FormState, formData: FormData): Promise<FormState> {
  const { state } = await submit("/auth/reset-password", resetPasswordFields, formData, { token });
  if (state) return state;
  redirect("/login?notice=reset");
}

export async function verifyEmail(token: string, id: string, _state: FormState, formData: FormData): Promise<FormState> {
  const { state } = await submit("/auth/verify-email", [], formData, { token, id });
  if (state) return state;
  redirect("/login?notice=verified");
}

export async function logout() {
  const token = await getToken();
  if (token) await attempt(() => api("/auth/logout", { method: "POST", token }));
  await deleteSession();
  redirect("/login");
}
