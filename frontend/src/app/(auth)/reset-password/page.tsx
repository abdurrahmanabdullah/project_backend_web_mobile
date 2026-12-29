import type { Metadata } from "next";
import { Suspense } from "react";
import { ActionForm } from "@/components/ui/action-form";
import { Notice } from "@/components/ui/notice";
import { resetPassword } from "@/features/auth/actions";
import { resetPasswordFields } from "@/features/auth/fields";

export const metadata: Metadata = { title: "Reset password", referrer: "no-referrer" };

export default function ResetPasswordPage({ searchParams }: PageProps<"/reset-password">) {
  return (
    <>
      <h1 className="text-lg font-semibold">Reset password</h1>
      <Suspense>
        <ResetForm searchParams={searchParams} />
      </Suspense>
    </>
  );
}

async function ResetForm({ searchParams }: Pick<PageProps<"/reset-password">, "searchParams">) {
  const { token } = await searchParams;
  if (typeof token !== "string") return <Notice tone="error">This reset link is not valid.</Notice>;
  return (
    <ActionForm fields={resetPasswordFields} action={resetPassword.bind(null, token)} submitLabel="Change password" />
  );
}
