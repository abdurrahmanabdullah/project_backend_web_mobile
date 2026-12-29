export type Option = { value: string; label: string };

/** Describes one input. Plain data, so it can go from server to client. */
export type Field = {
  name: string;
  label: string;
  type?: "text" | "email" | "password" | "date" | "time" | "number" | "url" | "textarea" | "select";
  optional?: boolean;
  minLength?: number;
  /** Must equal the value of this other field. */
  matches?: string;
  options?: Option[];
  autoComplete?: string;
};

export type Values = Record<string, string>;

export type FormState = {
  error?: string;
  success?: string;
  fieldErrors?: Values;
  /** What was typed, so a failed submit does not clear the form. */
  values?: Values;
};

export type FormAction = (state: FormState, formData: FormData) => Promise<FormState>;

const EMAIL = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

function check(field: Field, value: string, values: Values): string | undefined {
  if (!value) return field.optional ? undefined : `${field.label} is required.`;
  if (field.type === "email" && !EMAIL.test(value)) return "Enter a valid email address.";
  if (field.type === "number" && !/^\d+$/.test(value)) return "Enter a whole number.";
  if (field.type === "url" && !/^(https?:\/\/|\/)/.test(value)) return "Enter a link starting with http:// or https://.";
  if (field.minLength && value.length < field.minLength) return `Use at least ${field.minLength} characters.`;
  if (field.matches && value !== values[field.matches]) return "The two values do not match.";
}

/** Reads and validates only the declared fields; anything else is ignored. */
export function parseForm(
  fields: Field[],
  formData: FormData,
): { ok: true; values: Values } | { ok: false; state: FormState } {
  const values: Values = {};
  for (const field of fields) {
    const raw = String(formData.get(field.name) ?? "");
    values[field.name] = field.type === "password" ? raw : raw.trim();
  }
  const fieldErrors: Values = {};
  for (const field of fields) {
    const error = check(field, values[field.name], values);
    if (error) fieldErrors[field.name] = error;
  }
  if (Object.keys(fieldErrors).length === 0) return { ok: true, values };
  return { ok: false, state: { fieldErrors, values: withoutPasswords(fields, values) } };
}

export function withoutPasswords(fields: Field[], values: Values): Values {
  const hidden = new Set(fields.filter((f) => f.type === "password").map((f) => f.name));
  return Object.fromEntries(Object.entries(values).filter(([name]) => !hidden.has(name)));
}
