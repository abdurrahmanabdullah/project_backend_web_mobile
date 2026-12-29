import type { Field } from "@/lib/forms";

const email: Field = { name: "email", label: "Email", type: "email", autoComplete: "email" };

const newPassword: Field[] = [
  { name: "password", label: "Password", type: "password", minLength: 8, autoComplete: "new-password" },
  {
    name: "password_confirmation",
    label: "Confirm password",
    type: "password",
    matches: "password",
    autoComplete: "new-password",
  },
];

export const loginFields: Field[] = [
  email,
  { name: "password", label: "Password", type: "password", autoComplete: "current-password" },
];
export const registerFields: Field[] = [
  { name: "name", label: "Name", minLength: 2, autoComplete: "name" },
  email,
  ...newPassword,
];
export const forgotPasswordFields: Field[] = [email];
export const resetPasswordFields: Field[] = [email, ...newPassword];
