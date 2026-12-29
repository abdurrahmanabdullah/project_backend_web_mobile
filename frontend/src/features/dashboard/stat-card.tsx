import { cardClass } from "@/components/ui/card";

export function StatCard({ label, value }: { label: string; value: number }) {
  return (
    <div className={`${cardClass} p-6`}>
      <p className="text-sm text-gray-500 dark:text-gray-400">{label}</p>
      <p className="mt-1 text-3xl font-bold">{value}</p>
    </div>
  );
}
