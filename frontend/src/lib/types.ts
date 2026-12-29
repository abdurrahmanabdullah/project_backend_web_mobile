export type Role = "admin" | "user";

export type User = {
  id: string;
  name: string;
  email: string;
  phone: string | null;
  image: string | null;
  role: Role;
};

type Named = { id: string; name: string };

export type Department = Named & { created_at: string };
export type Designation = Named & {
  department_id: string;
  created_at: string;
  department: Named | null;
};
export type Holiday = Named & { date: string };
export type Status = Named & { created_at: string };
export type WorkSchedule = Named & {
  start_time: string;
  end_time: string;
  break_duration_minutes: string;
};
export type Employee = Named & {
  email: string;
  username: string;
  role: string;
  is_active: boolean;
  created_at: string;
};
export type Attendance = {
  id: string;
  date: string;
  status: string;
  check_in_time: string | null;
  check_out_time: string | null;
  user?: Named | null;
};
export type LateApplication = {
  id: string;
  date: string;
  reason: string;
  created_at: string;
  updated_at: string;
  user?: Named | null;
  status: Named | null;
};
export type AppNotification = {
  id: string;
  title: string;
  message: string;
  type: string;
  is_read: boolean | string;
  created_at: string;
  user?: Named | null;
  lateApplication: { id: string; date: string } | null;
};
export type Settings = {
  site_name: string;
  site_description: string;
  site_logo: string;
  site_favicon: string;
  contact_email: string;
  contact_phone: string;
};
