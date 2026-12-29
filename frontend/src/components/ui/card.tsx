import type { ReactNode } from "react";

export const cardClass = "rounded-lg bg-white shadow-md dark:bg-gray-800";

export function FormCard({ title, children }: { title: string; children: ReactNode }) {
  return (
    <section className={`${cardClass} mx-auto w-full max-w-md p-8`}>
      <h1 className="mb-6 text-2xl font-bold">{title}</h1>
      {children}
    </section>
  );
}
