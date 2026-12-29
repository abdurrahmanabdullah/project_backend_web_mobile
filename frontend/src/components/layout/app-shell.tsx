import { LogOut } from "lucide-react";
import Image from "next/image";
import Link from "next/link";
import { Suspense, type ReactNode } from "react";
import { PageSkeleton } from "@/components/ui/skeleton";
import { logout } from "@/features/auth/actions";
import { APP_NAME } from "@/lib/config";
import { requireRole } from "@/lib/session";
import type { Role } from "@/lib/types";
import { Avatar } from "./avatar";
import { navItems } from "./nav-items";
import { NavAnchor, NavLink } from "./nav-link";
import { ThemeToggle } from "./theme-toggle";

/** Sidebar and top bar. They are static; only the user menu and page wait for data. */
export function AppShell({ area, children }: { area: Role; children: ReactNode }) {
  const items = navItems[area];
  return (
    <div className="min-h-screen">
      <aside className="fixed inset-y-0 left-0 z-20 w-16 overflow-y-auto bg-gray-800 px-2 py-4 lg:w-64 dark:bg-gray-950">
        <Link
          href={`/${area}/dashboard`}
          className="mb-4 hidden px-3 py-2 text-xl font-bold text-white capitalize lg:block"
        >
          {APP_NAME} {area}
        </Link>
        <nav aria-label="Main" className="space-y-1">
          <Suspense fallback={items.map((item) => <NavAnchor key={item.href} {...item} />)}>
            {items.map((item) => (
              <NavLink key={item.href} {...item} />
            ))}
          </Suspense>
        </nav>
      </aside>
      <div className="ml-16 lg:ml-64">
        <header className="flex h-16 items-center justify-between border-b border-gray-200 bg-white px-4 shadow-sm sm:px-8 dark:border-gray-700 dark:bg-gray-800">
          <Link href={`/${area}/dashboard`} aria-label="Dashboard">
            <Image src="/logo.png" alt={APP_NAME} width={32} height={32} />
          </Link>
          <div className="flex items-center gap-4">
            <ThemeToggle />
            <Suspense fallback={<span className="size-8 rounded-full bg-gray-200 dark:bg-gray-700" />}>
              <UserMenu area={area} />
            </Suspense>
          </div>
        </header>
        <main className="space-y-6 p-4 sm:p-8">
          <Suspense fallback={<PageSkeleton />}>{children}</Suspense>
        </main>
      </div>
    </div>
  );
}

async function UserMenu({ area }: { area: Role }) {
  const user = await requireRole(area);
  return (
    <div className="flex items-center gap-3">
      <Link href={`/${area}/profile`} className="flex items-center gap-2 hover:underline">
        <Avatar src={user.image} name={user.name} />
        <span className="hidden text-sm md:block">{user.name}</span>
      </Link>
      <form action={logout}>
        <button aria-label="Log out" title="Log out" className="cursor-pointer p-2">
          <LogOut className="size-5" />
        </button>
      </form>
    </div>
  );
}
