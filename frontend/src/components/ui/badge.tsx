const GREEN = "bg-green-100 text-green-800 dark:bg-green-900/40 dark:text-green-300";
const RED = "bg-red-100 text-red-800 dark:bg-red-900/40 dark:text-red-300";
const GRAY = "bg-gray-100 text-gray-800 dark:bg-gray-700 dark:text-gray-200";

const colors: Record<string, string> = {
  present: GREEN,
  approved: GREEN,
  absent: RED,
  rejected: RED,
  late: "bg-orange-100 text-orange-800 dark:bg-orange-900/40 dark:text-orange-300",
  pending: "bg-yellow-100 text-yellow-800 dark:bg-yellow-900/40 dark:text-yellow-300",
};

const badgeClass = "inline-flex rounded-full px-2 py-1 text-xs font-semibold capitalize";

export function StatusBadge({ status }: { status: string | null | undefined }) {
  if (!status) return "-";
  return <span className={`${badgeClass} ${colors[status.toLowerCase()] ?? GRAY}`}>{status}</span>;
}

export function ActiveBadge({ active }: { active: boolean }) {
  return <span className={`${badgeClass} ${active ? GREEN : RED}`}>{active ? "Active" : "Inactive"}</span>;
}
