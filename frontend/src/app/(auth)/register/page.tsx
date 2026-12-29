import type { Metadata } from "next";
import Link from "next/link";
import { ActionForm } from "@/components/ui/action-form";
import { register } from "@/features/auth/actions";
import { registerFields } from "@/features/auth/fields";

export const metadata: Metadata = { title: "Create an account" };

export default function Page() {
  return (
    <>
      <h1 className="text-lg font-semibold">Create an account</h1>
      <ActionForm fields={registerFields} action={register} submitLabel="Register" />
      <Link href="/login" className="text-sm text-blue-600 dark:text-blue-400">
        Back to login
      </Link>
    </>
  );
}
