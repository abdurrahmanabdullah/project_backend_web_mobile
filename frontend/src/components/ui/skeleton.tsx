export function PageSkeleton() {
  return (
    <div role="status" aria-label="Loading" className="animate-pulse space-y-6">
      <div className="h-8 w-48 rounded bg-gray-200 dark:bg-gray-700" />
      <div className="h-80 rounded-lg bg-gray-200 dark:bg-gray-700" />
    </div>
  );
}
