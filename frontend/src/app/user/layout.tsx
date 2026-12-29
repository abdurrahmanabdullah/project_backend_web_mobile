import type { ReactNode } from "react";
import { AppShell } from "@/components/layout/app-shell";

export default function UserLayout({ children }: { children: ReactNode }) {
  return <AppShell area="user">{children}</AppShell>;
}
