import type { Field } from "@/lib/forms";

export const settingsFields: Field[] = [
  { name: "site_name", label: "Site name" },
  { name: "site_description", label: "Site description", type: "textarea" },
  { name: "site_logo", label: "Site logo link", type: "url", optional: true },
  { name: "site_favicon", label: "Site favicon link", type: "url", optional: true },
  { name: "contact_email", label: "Contact email", type: "email" },
  { name: "contact_phone", label: "Contact phone" },
];
