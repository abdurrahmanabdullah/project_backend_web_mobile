import type { Metadata } from "next";
import { ResourceForm } from "@/features/resources/resource-form";

export const metadata: Metadata = { title: "Edit" };

export default function Page({ params }: PageProps<"/admin/[resource]/edit/[id]">) {
  return <ResourceForm params={params} />;
}
