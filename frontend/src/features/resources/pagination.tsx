import { ButtonLink } from "@/components/ui/button";

type Props = { path: string; search: string; page: number; hasNext: boolean };

/** Previous/next only: the API does not say how many records there are. */
export function Pagination({ path, search, page, hasNext }: Props) {
  if (page === 1 && !hasNext) return null;
  const href = (target: number) =>
    `${path}?${new URLSearchParams({ ...(search && { search }), page: String(target) })}`;
  return (
    <nav aria-label="Pagination" className="flex items-center justify-end gap-3 text-sm">
      {page > 1 && (
        <ButtonLink href={href(page - 1)} variant="secondary">
          Previous
        </ButtonLink>
      )}
      <span>Page {page}</span>
      {hasNext && (
        <ButtonLink href={href(page + 1)} variant="secondary">
          Next
        </ButtonLink>
      )}
    </nav>
  );
}
