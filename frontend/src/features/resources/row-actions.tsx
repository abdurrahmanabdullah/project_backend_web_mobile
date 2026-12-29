"use client";

import { Pencil, Trash2 } from "lucide-react";
import Link from "next/link";
import { useRef, useState, useTransition } from "react";
import { buttonClass } from "@/components/ui/button";
import { deleteResource } from "./actions";

type Props = { slug: string; id: string; editHref?: string; canDelete?: boolean };

export function RowActions({ slug, id, editHref, canDelete }: Props) {
  const dialog = useRef<HTMLDialogElement>(null);
  const [error, setError] = useState<string>();
  const [pending, startTransition] = useTransition();

  const confirm = () =>
    startTransition(async () => {
      const result = await deleteResource(slug, id);
      if (result.error) setError(result.error);
      else dialog.current?.close();
    });

  return (
    <div className="flex items-center gap-3">
      {editHref && (
        <Link href={editHref} aria-label="Edit" className="text-indigo-600 hover:text-indigo-800 dark:text-indigo-400">
          <Pencil className="size-4" />
        </Link>
      )}
      {canDelete && (
        <>
          <button
            type="button"
            aria-label="Delete"
            onClick={() => {
              setError(undefined);
              dialog.current?.showModal();
            }}
            className="cursor-pointer text-red-600 hover:text-red-800 dark:text-red-400"
          >
            <Trash2 className="size-4" />
          </button>
          <dialog
            ref={dialog}
            aria-label="Confirm delete"
            className="m-auto w-full max-w-md rounded-lg bg-white p-6 text-center whitespace-normal shadow-xl backdrop:bg-black/50 dark:bg-gray-800 dark:text-gray-100"
          >
            <h3 className="text-lg font-medium">Delete this record?</h3>
            <p className="mt-2 text-sm text-gray-500 dark:text-gray-400">This cannot be undone.</p>
            {error && (
              <p role="alert" className="mt-3 text-sm text-red-600 dark:text-red-400">
                {error}
              </p>
            )}
            <div className="mt-6 flex justify-center gap-3">
              <button type="button" className={buttonClass("secondary")} onClick={() => dialog.current?.close()}>
                Cancel
              </button>
              <button type="button" disabled={pending} className={buttonClass("danger")} onClick={confirm}>
                {pending ? "Deleting..." : "Delete"}
              </button>
            </div>
          </dialog>
        </>
      )}
    </div>
  );
}
