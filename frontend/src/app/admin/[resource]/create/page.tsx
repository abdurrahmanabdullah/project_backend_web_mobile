import type { Metadata } from "next";
import { resourceParams } from "@/features/resources/registry";
import { ResourceForm } from "@/features/resources/resource-form";

export const metadata: Metadata = { title: "Create" };

export const generateStaticParams = () => resourceParams("admin", (r) => Boolean(r.form));

export default function Page({ params }: PageProps<"/admin/[resource]/create">) {
  return <ResourceForm params={params} />;
}
