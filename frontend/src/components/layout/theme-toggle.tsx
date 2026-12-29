"use client";

import { Moon, Sun } from "lucide-react";


export function ThemeToggle() {
  const toggle = () => {
    const dark = document.documentElement.classList.toggle("dark");
    localStorage.setItem("darkMode", String(dark));
  };
  return (
    <button
      type="button"
      onClick={toggle}
      aria-label="Toggle dark mode"
      className="cursor-pointer rounded-lg bg-gray-200 p-2 text-gray-600 dark:bg-gray-700 dark:text-gray-300"
    >
      <Moon className="size-5 dark:hidden" />
      <Sun className="hidden size-5 dark:block" />
    </button>
  );
}
