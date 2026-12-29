import type { Metadata } from "next";
import { findResource, resourceParams } from "@/features/resources/registry";
import { ResourceList } from "@/features/resources/resource-list";

export const generateStaticParams = () => resourceParams("admin");

export async function generateMetadata({ params }: PageProps<"/admin/[resource]">): Promise<Metadata> {
  return { title: findResource("admin", (await params).resource)?.title };
}

export default function Page({ params, searchParams }: PageProps<"/admin/[resource]">) {
  return <ResourceList area="admin" params={params} searchParams={searchParams} />;
}
