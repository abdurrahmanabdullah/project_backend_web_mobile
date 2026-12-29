import type { Metadata } from "next";
import { StatusBadge } from "@/components/ui/badge";
import { ApiNotice } from "@/components/ui/notice";
import { PageHeader } from "@/components/ui/page-header";
import { DataTable } from "@/components/ui/table";
import { StatCard } from "@/features/dashboard/stat-card";
import { formatDate } from "@/lib/format";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import type { Attendance, Employee } from "@/lib/types";

export const metadata: Metadata = { title: "Dashboard" };

type Dashboard = {
  departmentCount: number;
  userCount: number;
  holidayCount: number;
  recentAttendances: Attendance[];
  recentUsers: Employee[];
};

const RECENT = 5;

export default async function AdminDashboardPage() {
  await requireRole("admin");
  const { data, error } = await attempt(() => authApi<Dashboard>("/admin/dashboard"));
  if (error) return <ApiNotice error={error} endpoint="GET /admin/dashboard" />;

  // The API returns every record, unsorted.
  const attendances = data.recentAttendances
    .toSorted((a, b) => b.date.localeCompare(a.date))
    .slice(0, RECENT);
  const users = data.recentUsers
    .toSorted((a, b) => b.created_at.localeCompare(a.created_at))
    .slice(0, RECENT);

  return (
    <>
      <PageHeader title="Dashboard" />
      <div className="grid gap-4 sm:grid-cols-3">
        <StatCard label="Departments" value={data.departmentCount} />
        <StatCard label="Users" value={data.userCount} />
        <StatCard label="Holidays" value={data.holidayCount} />
      </div>
      <h2 className="text-lg font-semibold">Recent attendance</h2>
      <DataTable
        rows={attendances}
        columns={[
          { label: "User", cell: (row) => row.user?.name ?? "-" },
          { label: "Date", cell: (row) => formatDate(row.date) },
          { label: "Status", cell: (row) => <StatusBadge status={row.status} /> },
          { label: "Check in", cell: (row) => row.check_in_time ?? "--:--" },
          { label: "Check out", cell: (row) => row.check_out_time ?? "--:--" },
        ]}
      />
      <h2 className="text-lg font-semibold">Recent users</h2>
      <DataTable
        rows={users}
        columns={[
          { label: "Name", cell: (row) => row.name },
          { label: "Email", cell: (row) => row.email },
          { label: "Role", cell: (row) => <span className="capitalize">{row.role}</span> },
          { label: "Created at", cell: (row) => formatDate(row.created_at) },
        ]}
      />
    </>
  );
}
