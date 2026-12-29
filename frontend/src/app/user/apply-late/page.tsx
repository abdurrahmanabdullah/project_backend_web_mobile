import type { Metadata } from "next";
import { ActionForm } from "@/components/ui/action-form";
import { FormCard } from "@/components/ui/card";
import { applyLate } from "@/features/late-application/actions";
import { applyLateFields } from "@/features/late-application/fields";
import { requireRole } from "@/lib/session";

export const metadata: Metadata = { title: "Apply late" };

export default async function ApplyLatePage() {
  await requireRole("user");
  return (
    <FormCard title="Apply for late attendance">
      <ActionForm fields={applyLateFields} action={applyLate} submitLabel="Submit" />
    </FormCard>
  );
}
