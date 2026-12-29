import { redirect } from "next/navigation";
import { Suspense } from "react";
import { PageSkeleton } from "@/components/ui/skeleton";
import { getCurrentUser } from "@/lib/session";

export default function HomePage() {
  return (
    <Suspense fallback={<PageSkeleton />}>
      <RedirectToDashboard />
    </Suspense>
  );
}

async function RedirectToDashboard(): Promise<never> {
  const { role } = await getCurrentUser();
  redirect(role === "admin" ? "/admin/dashboard" : "/user/dashboard");
}
