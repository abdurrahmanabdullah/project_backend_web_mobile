import type { Metadata } from "next";
import { Suspense } from "react";
import { ActionForm } from "@/components/ui/action-form";
import { Notice } from "@/components/ui/notice";
import { verifyEmail } from "@/features/auth/actions";

export const metadata: Metadata = { title: "Verify email", referrer: "no-referrer" };

export default function VerifyEmailPage({ searchParams }: PageProps<"/verify-email">) {
  return (
    <>
      <h1 className="text-lg font-semibold">Verify your email</h1>
      <Suspense>
        <VerifyForm searchParams={searchParams} />
      </Suspense>
    </>
  );
}

/** A button, because mail scanners open links and would use up the token. */
async function VerifyForm({ searchParams }: Pick<PageProps<"/verify-email">, "searchParams">) {
  const { token, id } = await searchParams;
  if (typeof token !== "string" || typeof id !== "string") {
    return <Notice tone="error">This verification link is not valid.</Notice>;
  }
  return <ActionForm fields={[]} action={verifyEmail.bind(null, token, id)} submitLabel="Verify email" />;
}
