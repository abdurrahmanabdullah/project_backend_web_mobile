import type { Metadata } from "next";
import { StatusBadge } from "@/components/ui/badge";
import { ApiNotice } from "@/components/ui/notice";
import { PageHeader } from "@/components/ui/page-header";
import { DataTable } from "@/components/ui/table";
import { StatCard } from "@/features/dashboard/stat-card";
import { formatDate } from "@/lib/format";
import { attempt } from "@/lib/result";
import { authApi, requireRole } from "@/lib/session";
import type { Attendance } from "@/lib/types";

export const metadata: Metadata = { title: "Dashboard" };

type Dashboard = { myAttendanceCount: number; myRecentAttendances: Attendance[] };

export default async function UserDashboardPage() {
  const user = await requireRole("user");
  const { data, error } = await attempt(() => authApi<Dashboard>("/user/dashboard"));
  return (
    <>
      <PageHeader title={`Welcome, ${user.name}`} />
      {error ? (
        <ApiNotice error={error} endpoint="GET /user/dashboard" />
      ) : (
        <>
          <div className="grid gap-4 sm:grid-cols-3">
            <StatCard label="My attendance records" value={data.myAttendanceCount} />
          </div>
          <h2 className="text-lg font-semibold">My recent attendance</h2>
          <DataTable
            rows={data.myRecentAttendances}
            columns={[
              { label: "Date", cell: (row) => formatDate(row.date) },
              { label: "Status", cell: (row) => <StatusBadge status={row.status} /> },
              { label: "Check in", cell: (row) => row.check_in_time ?? "--:--" },
              { label: "Check out", cell: (row) => row.check_out_time ?? "--:--" },
            ]}
          />
        </>
      )}
    </>
  );
}
