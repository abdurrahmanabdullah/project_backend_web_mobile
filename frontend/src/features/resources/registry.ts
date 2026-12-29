import type { Role } from "@/lib/types";
import { adminResources } from "./admin";
import type { Resource } from "./types";
import { userResources } from "./user";

const resources: Resource[] = [...adminResources, ...userResources];

export function findResource(area: Role, slug: string): Resource | undefined {
  return resources.find((r) => r.area === area && r.slug === slug);
}

export function resourceParams(area: Role, filter: (r: Resource) => boolean = () => true) {
  return resources.filter((r) => r.area === area && filter(r)).map((r) => ({ resource: r.slug }));
}
