import type { Metadata } from "next";
import Link from "next/link";
import { ActionForm } from "@/components/ui/action-form";
import { forgotPassword } from "@/features/auth/actions";
import { forgotPasswordFields } from "@/features/auth/fields";

export const metadata: Metadata = { title: "Forgot password" };

export default function Page() {
  return (
    <>
      <h1 className="text-lg font-semibold">Forgot password</h1>
      <ActionForm fields={forgotPasswordFields} action={forgotPassword} submitLabel="Send reset link" />
      <Link href="/login" className="text-sm text-blue-600 dark:text-blue-400">
        Back to login
      </Link>
    </>
  );
}
