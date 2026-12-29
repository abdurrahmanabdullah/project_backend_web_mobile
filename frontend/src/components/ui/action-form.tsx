"use client";

import { useActionState } from "react";
import type { Field, FormAction, Values } from "@/lib/forms";
import { ButtonLink, buttonClass } from "./button";
import { Notice } from "./notice";

export const inputClass =
  "block w-full rounded-md border border-gray-300 bg-white px-3 py-2 text-gray-900 shadow-sm focus:border-cyan-500 focus:ring-1 focus:ring-cyan-500 focus:outline-none dark:border-gray-600 dark:bg-gray-700 dark:text-gray-100";

type Props = {
  fields: Field[];
  action: FormAction;
  submitLabel: string;
  values?: Values;
  cancelHref?: string;
};

/** Every form in the app: renders the fields and shows the action's result. */
export function ActionForm({ fields, action, submitLabel, values, cancelHref }: Props) {
  const [state, formAction, pending] = useActionState(action, {});
  const current = { ...values, ...state.values };

  return (
    <form action={formAction} noValidate className="space-y-5">
      {state.error && <Notice tone="error">{state.error}</Notice>}
      {state.success && <Notice tone="success">{state.success}</Notice>}
      {fields.map((field) => (
        <FormField
          key={field.name}
          field={field}
          value={current[field.name] ?? ""}
          error={state.fieldErrors?.[field.name]}
        />
      ))}
      <div className="flex gap-3">
        <button disabled={pending} className={buttonClass()}>
          {pending ? "Please wait..." : submitLabel}
        </button>
        {cancelHref && (
          <ButtonLink href={cancelHref} variant="secondary">
            Cancel
          </ButtonLink>
        )}
      </div>
    </form>
  );
}

function FormField({ field, value, error }: { field: Field; value: string; error?: string }) {
  const { name, label, type = "text", options = [], autoComplete } = field;
  const errorId = `${name}-error`;
  const props = {
    id: name,
    name,
    defaultValue: value,
    required: !field.optional,
    autoComplete,
    className: inputClass,
    "aria-invalid": Boolean(error),
    "aria-describedby": error ? errorId : undefined,
  };

  return (
    <div className="space-y-1">
      <label htmlFor={name} className="block text-sm font-medium">
        {label}
        {field.optional && <span className="text-gray-500 dark:text-gray-400"> (optional)</span>}
      </label>
      {type === "textarea" ? (
        <textarea {...props} rows={5} />
      ) : type === "select" ? (
        // Remounting on change makes React apply the new default after a submit.
        <select {...props} key={value}>
          <option value="">Select {label.toLowerCase()}</option>
          {options.map((option) => (
            <option key={option.value} value={option.value}>
              {option.label}
            </option>
          ))}
        </select>
      ) : (
        <input {...props} type={type} inputMode={type === "number" ? "numeric" : undefined} />
      )}
      {error && (
        <p id={errorId} className="text-sm text-red-600 dark:text-red-400">
          {error}
        </p>
      )}
    </div>
  );
}
