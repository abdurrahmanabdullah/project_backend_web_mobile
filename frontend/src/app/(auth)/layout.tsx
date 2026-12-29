import type { ReactNode } from "react";
import { cardClass } from "@/components/ui/card";
import { APP_NAME } from "@/lib/config";

export default function AuthLayout({ children }: { children: ReactNode }) {
  return (
    <main className="flex min-h-screen items-center justify-center p-4">
      <div className={`${cardClass} w-full max-w-md space-y-6 p-8`}>
        <p className="text-center text-2xl font-bold">{APP_NAME}</p>
        {children}
      </div>
    </main>
  );
}
