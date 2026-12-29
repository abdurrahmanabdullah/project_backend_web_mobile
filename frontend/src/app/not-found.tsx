import { ButtonLink } from "@/components/ui/button";

export default function NotFound() {
  return (
    <div className="flex flex-col items-center gap-4 py-24 text-center">
      <h1 className="text-2xl font-bold">Page not found</h1>
      <ButtonLink href="/">Go to dashboard</ButtonLink>
    </div>
  );
}
