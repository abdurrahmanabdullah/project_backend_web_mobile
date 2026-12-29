"use client";

import { buttonClass } from "@/components/ui/button";

export default function ErrorPage() {
  return (
    <div role="alert" className="flex flex-col items-center gap-4 py-24 text-center">
      <h1 className="text-2xl font-bold">Something went wrong</h1>
      <p className="text-gray-500 dark:text-gray-400">The server may be offline. Please try again.</p>
      <button type="button" className={buttonClass()} onClick={() => window.location.reload()}>
        Try again
      </button>
    </div>
  );
}
