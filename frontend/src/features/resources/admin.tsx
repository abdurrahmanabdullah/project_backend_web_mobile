import { ActiveBadge, StatusBadge } from "@/components/ui/badge";
import { LongText } from "@/components/ui/long-text";
import { formatDate, isTrue, plainText } from "@/lib/format";
import type {
  AppNotification,
  Attendance,
  Department,
  Designation,
  Employee,
  Holiday,
  LateApplication,
  Status,
  WorkSchedule,
} from "@/lib/types";
import { defineResource } from "./types";

const nameField = { name: "name", label: "Name" };

const departments = defineResource<Department>({
  area: "admin",
  slug: "departments",
  title: "Departments",
  singular: "department",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => row.name,
  form: { fields: [nameField] },
  canDelete: true,
});

const designations = defineResource<Designation>({
  area: "admin",
  slug: "designations",
  title: "Designations",
  singular: "designation",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Department", cell: (row) => row.department?.name ?? "-" },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => `${row.name} ${row.department?.name ?? ""}`,
  form: {
    fields: [nameField, { name: "department_id", label: "Department", type: "select" }],
    createPath: "/admin/designations",
    options: { department_id: "/admin/designations/create" },
  },
  canDelete: true,
});

const holidays = defineResource<Holiday>({
  area: "admin",
  slug: "holidays",
  title: "Holidays",
  singular: "holiday",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Date", cell: (row) => formatDate(row.date) },
  ],
  searchText: (row) => `${row.name} ${row.date}`,
  form: { fields: [nameField, { name: "date", label: "Date", type: "date" }] },
  canDelete: true,
});

const statuses = defineResource<Status>({
  area: "admin",
  slug: "statuses",
  title: "Application statuses",
  singular: "status",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => row.name,
  form: { fields: [nameField] },
  canDelete: true,
});

const workSchedules = defineResource<WorkSchedule>({
  area: "admin",
  slug: "work-schedules",
  title: "Work schedules",
  singular: "work schedule",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Start time", cell: (row) => row.start_time },
    { label: "End time", cell: (row) => row.end_time },
    { label: "Break (minutes)", cell: (row) => row.break_duration_minutes },
  ],
  searchText: (row) => row.name,
  form: {
    fields: [
      nameField,
      { name: "start_time", label: "Start time", type: "time" },
      { name: "end_time", label: "End time", type: "time" },
      { name: "break_duration_minutes", label: "Break duration (minutes)", type: "number" },
    ],
  },
  canDelete: true,
});

const users = defineResource<Employee>({
  area: "admin",
  slug: "users",
  title: "Users",
  singular: "user",
  columns: [
    { label: "Name", cell: (row) => row.name },
    { label: "Email", cell: (row) => row.email },
    { label: "Username", cell: (row) => row.username },
    { label: "Role", cell: (row) => <span className="capitalize">{row.role}</span> },
    { label: "Status", cell: (row) => <ActiveBadge active={row.is_active} /> },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => `${row.name} ${row.email} ${row.username} ${row.role}`,
});

const attendances = defineResource<Attendance>({
  area: "admin",
  slug: "attendances",
  title: "Daily attendance",
  singular: "attendance record",
  columns: [
    { label: "User", cell: (row) => row.user?.name ?? "-" },
    { label: "Date", cell: (row) => formatDate(row.date) },
    { label: "Status", cell: (row) => <StatusBadge status={row.status} /> },
    { label: "Check in", cell: (row) => row.check_in_time ?? "--:--" },
    { label: "Check out", cell: (row) => row.check_out_time ?? "--:--" },
  ],
  searchText: (row) => `${row.user?.name ?? ""} ${row.date} ${row.status}`,
  canDelete: true,
});

const lateApplications = defineResource<LateApplication>({
  area: "admin",
  slug: "late-applications",
  title: "Late applications",
  singular: "late application",
  columns: [
    { label: "User", cell: (row) => row.user?.name ?? "-" },
    { label: "Date", cell: (row) => formatDate(row.date) },
    { label: "Reason", cell: (row) => <LongText text={plainText(row.reason)} /> },
    { label: "Status", cell: (row) => <StatusBadge status={row.status?.name} /> },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
    { label: "Updated at", cell: (row) => formatDate(row.updated_at) },
  ],
  searchText: (row) =>
    `${row.user?.name ?? ""} ${row.date} ${plainText(row.reason)} ${row.status?.name ?? ""}`,
});

const notifications = defineResource<AppNotification>({
  area: "admin",
  slug: "notifications",
  title: "Notifications",
  singular: "notification",
  columns: [
    { label: "User", cell: (row) => row.user?.name ?? "-" },
    { label: "Title", cell: (row) => row.title },
    { label: "Message", cell: (row) => <LongText text={plainText(row.message)} /> },
    { label: "Type", cell: (row) => row.type },
    { label: "Late application", cell: (row) => formatDate(row.lateApplication?.date) },
    { label: "Read", cell: (row) => (isTrue(row.is_read) ? "Yes" : "No") },
    { label: "Created at", cell: (row) => formatDate(row.created_at) },
  ],
  searchText: (row) => `${row.user?.name ?? ""} ${row.title} ${row.message} ${row.type}`,
});

export const adminResources = [
  departments,
  designations,
  holidays,
  statuses,
  workSchedules,
  users,
  attendances,
  lateApplications,
  notifications,
];
