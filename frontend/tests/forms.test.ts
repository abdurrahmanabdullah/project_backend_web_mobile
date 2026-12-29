import { describe, expect, it } from "vitest";
import { registerFields } from "@/features/auth/fields";
import { isTrue, plainText } from "@/lib/format";
import { parseForm, type Field } from "@/lib/forms";

function formData(values: Record<string, string>) {
  const data = new FormData();
  for (const [name, value] of Object.entries(values)) data.set(name, value);
  return data;
}

describe("parseForm", () => {
  it("trims values and drops fields that are not declared", () => {
    const result = parseForm([{ name: "name", label: "Name" }], formData({ name: " HR ", role: "admin" }));
    expect(result).toEqual({ ok: true, values: { name: "HR" } });
  });

  it("reports errors and never sends passwords back", () => {
    const result = parseForm(
      registerFields,
      formData({ name: "A", email: "nope", password: "short", password_confirmation: "other" }),
    );
    if (result.ok) throw new Error("should be invalid");
    expect(Object.keys(result.state.fieldErrors ?? {})).toEqual([
      "name",
      "email",
      "password",
      "password_confirmation",
    ]);
    expect(result.state.values).toEqual({ name: "A", email: "nope" });
  });

  it("allows empty optional fields but checks filled ones", () => {
    const fields: Field[] = [{ name: "image", label: "Image", type: "url", optional: true }];
    expect(parseForm(fields, formData({ image: "" })).ok).toBe(true);
    expect(parseForm(fields, formData({ image: "javascript:alert(1)" })).ok).toBe(false);
  });
});

describe("format", () => {
  it("strips HTML from old rich-text reasons", () => {
    expect(plainText("<p>Heavy&nbsp;<b>traffic</b></p>")).toBe("Heavy traffic");
  });

  it("reads booleans stored as text", () => {
    expect([true, "true", "false", false, null].map(isTrue)).toEqual([true, true, false, false, false]);
  });
});
