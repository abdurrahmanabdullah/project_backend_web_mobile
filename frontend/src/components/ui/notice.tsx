import type { ApiError } from "@/lib/api";

const tones = {
  error: "bg-red-50 text-red-700 dark:bg-red-900/30 dark:text-red-300",
  success: "bg-green-50 text-green-700 dark:bg-green-900/30 dark:text-green-300",
  warning: "bg-yellow-50 text-yellow-800 dark:bg-yellow-900/30 dark:text-yellow-200",
};

export function Notice({ tone, children }: { tone: keyof typeof tones; children: React.ReactNode }) {
  return (
    <p role={tone === "error" ? "alert" : "status"} className={`rounded-md p-3 text-sm ${tones[tone]}`}>
      {children}
    </p>
  );
}

/** A failed page load. A missing endpoint is named, so it is clear what to build. */
export function ApiNotice({ error, endpoint }: { error: ApiError; endpoint: string }) {
  if (error.status === 404 && error.message.startsWith("Cannot ")) {
    return <Notice tone="warning">This page is not available yet: the backend has no {endpoint} endpoint.</Notice>;
  }
  return <Notice tone="error">{error.message}</Notice>;
}
