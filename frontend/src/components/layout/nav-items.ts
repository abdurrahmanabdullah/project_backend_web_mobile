import type { Role } from "@/lib/types";

export type IconName = keyof typeof import("./icons").icons;
export type NavItem = { href: string; label: string; icon: IconName };

export const navItems: Record<Role, NavItem[]> = {
  admin: [
    { href: "/admin/dashboard", label: "Dashboard", icon: "grid" },
    { href: "/admin/notifications", label: "Notifications", icon: "bell" },
    { href: "/admin/departments", label: "Departments", icon: "layers" },
    { href: "/admin/designations", label: "Designations", icon: "tag" },
    { href: "/admin/attendances", label: "Daily attendance", icon: "calendar" },
    { href: "/admin/late-applications", label: "Late applications", icon: "clipboard" },
    { href: "/admin/statuses", label: "Statuses", icon: "check" },
    { href: "/admin/work-schedules", label: "Work schedules", icon: "clock" },
    { href: "/admin/holidays", label: "Holidays", icon: "sun" },
    { href: "/admin/users", label: "Users", icon: "users" },
    { href: "/admin/settings", label: "Settings", icon: "settings" },
  ],
  user: [
    { href: "/user/dashboard", label: "Dashboard", icon: "grid" },
    { href: "/user/notifications", label: "Notifications", icon: "bell" },
    { href: "/user/attendances", label: "My attendance", icon: "calendar" },
    { href: "/user/late-applications", label: "My late applications", icon: "clipboard" },
    { href: "/user/apply-late", label: "Apply late", icon: "clock" },
    { href: "/user/profile", label: "Profile", icon: "user" },
  ],
};
