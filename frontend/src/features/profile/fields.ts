import type { Field } from "@/lib/forms";

/** The API accepts no changes to email or phone, and has no file upload. */
export const profileFields: Field[] = [
  { name: "name", label: "Name", minLength: 2, autoComplete: "name" },
  { name: "image", label: "Image link", type: "url", optional: true },
];
