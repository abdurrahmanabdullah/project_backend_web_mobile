import type { Metadata } from "next";
import Link from "next/link";
import { Suspense } from "react";
import { ActionForm } from "@/components/ui/action-form";
import { Notice } from "@/components/ui/notice";
import { login } from "@/features/auth/actions";
import { loginFields } from "@/features/auth/fields";

export const metadata: Metadata = { title: "Login" };

const notices: Record<string, string> = {
  registered: "Registration successful. You can log in now.",
  reset: "Your password was changed. You can log in now.",
  verified: "Your email is verified. You can log in now.",
  expired: "Your session has ended. Please log in again.",
};

export default function LoginPage({ searchParams }: PageProps<"/login">) {
  return (
    <>
      <Suspense>
        <LoginNotice searchParams={searchParams} />
      </Suspense>
      <ActionForm fields={loginFields} action={login} submitLabel="Login" />
      <div className="flex justify-between text-sm text-blue-600 dark:text-blue-400">
        <Link href="/forgot-password">Forgot password?</Link>
        <Link href="/register">Create an account</Link>
      </div>
    </>
  );
}

async function LoginNotice({ searchParams }: Pick<PageProps<"/login">, "searchParams">) {
  const message = notices[String((await searchParams).notice)];
  return message ? <Notice tone="success">{message}</Notice> : null;
}
