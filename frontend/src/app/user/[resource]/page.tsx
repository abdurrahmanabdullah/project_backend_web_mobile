import type { Metadata } from "next";
import { findResource, resourceParams } from "@/features/resources/registry";
import { ResourceList } from "@/features/resources/resource-list";

export const generateStaticParams = () => resourceParams("user");

export async function generateMetadata({ params }: PageProps<"/user/[resource]">): Promise<Metadata> {
  return { title: findResource("user", (await params).resource)?.title };
}

export default function Page({ params, searchParams }: PageProps<"/user/[resource]">) {
  return <ResourceList area="user" params={params} searchParams={searchParams} />;
}
