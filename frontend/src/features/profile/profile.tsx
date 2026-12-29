import { ActionForm } from "@/components/ui/action-form";
import { FormCard } from "@/components/ui/card";
import { requireRole } from "@/lib/session";
import type { Role } from "@/lib/types";
import { updateProfile } from "./actions";
import { profileFields } from "./fields";

export async function Profile({ area }: { area: Role }) {
  const user = await requireRole(area);
  return (
    <FormCard title="Profile">
      <dl className="mb-6 grid grid-cols-[auto_1fr] gap-x-4 gap-y-2 text-sm">
        <dt className="text-gray-500 dark:text-gray-400">Email</dt>
        <dd>{user.email}</dd>
        <dt className="text-gray-500 dark:text-gray-400">Phone</dt>
        <dd>{user.phone ?? "-"}</dd>
      </dl>
      <ActionForm
        fields={profileFields}
        action={updateProfile}
        submitLabel="Update profile"
        values={{ name: user.name, image: user.image ?? "" }}
      />
    </FormCard>
  );
}
