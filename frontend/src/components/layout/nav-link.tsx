"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { icons } from "./icons";
import type { NavItem } from "./nav-items";

export function NavLink(item: NavItem) {
  const pathname = usePathname();
  return <NavAnchor {...item} active={pathname === item.href || pathname.startsWith(`${item.href}/`)} />;
}

export function NavAnchor({ href, label, icon, active = false }: NavItem & { active?: boolean }) {
  const Icon = icons[icon];
  return (
    <Link
      href={href}
      title={label}
      aria-current={active ? "page" : undefined}
      className={`flex items-center gap-2 rounded-md px-3 py-2 text-sm font-medium transition-colors ${
        active ? "bg-gray-900 text-white dark:bg-gray-700" : "text-gray-300 hover:bg-gray-700 hover:text-white"
      }`}
    >
      <Icon className="size-5 shrink-0" />
      <span className="sr-only lg:not-sr-only">{label}</span>
    </Link>
  );
}
