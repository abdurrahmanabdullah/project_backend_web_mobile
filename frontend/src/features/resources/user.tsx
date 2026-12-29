import { StatusBadge } from "@/components/ui/badge";
import { LongText } from "@/components/ui/long-text";
import { formatDate, isTrue, plainText } from "@/lib/format";
import type { AppNotification, Attendance, LateApplication } from "@/lib/types";
import { defineResource } from "./types";

const attendances = defineResource<Attendance>({
  area: "user",
  slug: "attendances",
  title: "My attendance",
  singular: "attendance record",
  columns: [
    { label: "Date", cell: (row) => formatDate(row.date) },
    { label: "Status", cell: (row) => <StatusBadge status={row.status} /> },
    { label: "Check in", cell: (row) => row.check_in_time ?? "--:--" },
    { label: "Check out", cell: (row) => row.check_out_time ?? "--:--" },
  ],
  searchText: (row) => `${row.date} ${row.status}`,
});

const lateApplications = defineResource<LateApplication>({
  area: "user",
  slug: "late-applications",
  title: "My late applications",
  singular: "late application",
  columns: [
    { label: "Date", cell: (row) => formatDate(row.date) },
    { label: "Reason", cell: (row) => <LongText text={plainText(row.reason)} /> },
    { label: "Status", cell: (row) => <StatusBadge status={row.status?.name} /> },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
    { label: "Updated at", cell: (row) => formatDate(row.updated_at) },
  ],
  searchText: (row) => `${row.date} ${plainText(row.reason)} ${row.status?.name ?? ""}`,
});

const notifications = defineResource<AppNotification>({
  area: "user",
  slug: "notifications",
  title: "My notifications",
  singular: "notification",
  columns: [
    { label: "Title", cell: (row) => row.title },
    { label: "Message", cell: (row) => <LongText text={plainText(row.message)} /> },
    { label: "Type", cell: (row) => row.type },
    { label: "Late application", cell: (row) => formatDate(row.lateApplication?.date) },
    { label: "Read", cell: (row) => (isTrue(row.is_read) ? "Yes" : "No") },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => `${row.title} ${row.message} ${row.type}`,
});

export const userResources = [attendances, lateApplications, notifications];
