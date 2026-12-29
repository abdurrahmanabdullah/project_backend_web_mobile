import type { Field } from "@/lib/forms";

export const applyLateFields: Field[] = [
  { name: "date", label: "Date", type: "date" },
  { name: "reason", label: "Reason", type: "textarea" },
];
