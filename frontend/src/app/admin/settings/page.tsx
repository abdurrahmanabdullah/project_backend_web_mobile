import type { Metadata } from "next";
import { ActionForm } from "@/components/ui/action-form";
import { FormCard } from "@/components/ui/card";
import { ApiNotice } from "@/components/ui/notice";
import { saveSettings } from "@/features/settings/actions";
import { settingsFields } from "@/features/settings/fields";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import type { Settings } from "@/lib/types";

export const metadata: Metadata = { title: "Settings" };

export default async function SettingsPage() {
  await requireRole("admin");
  const { data, error } = await attempt(() => authApi<Settings>("/admin/settings"));
  if (error) return <ApiNotice error={error} endpoint="GET /admin/settings" />;
  const values = Object.fromEntries(
    settingsFields.map(({ name }) => [name, data[name as keyof Settings] ?? ""]),
  );
  return (
    <FormCard title="Settings">
      <ActionForm fields={settingsFields} action={saveSettings} submitLabel="Save" values={values} />
    </FormCard>
  );
}
