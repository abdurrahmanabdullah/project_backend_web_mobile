/** Sample records for the docs. Each has the fields the API really returns. */
const id = '3f2b8c1e-5d4a-4b6f-9a7e-1c2d3e4f5a6b';
const relatedId = '9c8b7a6d-1e2f-4a3b-8c4d-5e6f7a8b9c0d';
const created_at = '2026-01-15T09:00:00.000Z';
const updated_at = created_at;
const saved = { created_at, updated_at, deleted_at: null };

const person = { id: relatedId, name: 'John Doe' };
const personWithEmail = { ...person, email: 'john@example.com' };

const department = { name: 'Engineering' };
const designation = { name: 'Software Engineer', department_id: relatedId };
const holiday = { name: 'New Year', date: '2026-01-01' };
const status = { name: 'Approved' };
const workSchedule = {
  name: 'Morning shift',
  start_time: '09:00',
  end_time: '18:00',
  break_duration_minutes: '60',
};
const attendance = {
  date: '2026-01-15',
  status: 'present',
  check_in_time: '09:02',
  check_out_time: '18:05',
};
const settings = {
  site_name: 'Time & Attendance',
  site_description: 'Attendance tracking',
  site_logo: 'https://example.com/logo.png',
  site_favicon: 'https://example.com/favicon.ico',
  contact_email: 'contact@example.com',
  contact_phone: '+8801700000000',
};
const user = {
  id,
  name: 'John Doe',
  email: 'john@example.com',
  username: 'john-doe',
  role: 'user',
  is_active: true,
  created_at,
};
const departmentOption = { id: relatedId, ...department };

/** list: in a list. form: in an edit form. created / removed: after saving / deleting. */
export const examples = {
  department: {
    list: { id, ...department, created_at },
    form: { id, ...department },
    created: { id, ...department, ...saved },
    removed: { ...department, ...saved },
  },
  designation: {
    list: { id, ...designation, created_at, department: departmentOption },
    form: {
      departments: [departmentOption],
      designation: { id, ...designation },
    },
    created: { id, ...designation, ...saved },
    removed: { ...designation, ...saved },
    departments: [departmentOption],
  },
  holiday: {
    list: { id, ...holiday },
    form: { id, ...holiday },
    created: { id, ...holiday, ...saved },
    removed: { ...holiday, ...saved },
  },
  status: {
    list: { id, ...status, created_at },
    form: { id, ...status },
    created: { id, ...status, created_at, updated_at },
    removed: { ...status, created_at, updated_at },
  },
  workSchedule: {
    list: { id, ...workSchedule },
    form: { id, ...workSchedule },
    created: { id, ...workSchedule, ...saved },
    removed: { ...workSchedule, ...saved },
  },
  attendance: {
    list: { id, user_id: relatedId, ...attendance, user: person },
    removed: { user_id: relatedId, ...attendance, ...saved },
  },
  lateApplication: {
    list: {
      id,
      user_id: relatedId,
      date: '2026-01-15',
      reason: 'Traffic jam',
      status_id: relatedId,
      created_at,
      updated_at,
      user: personWithEmail,
      status: { id: relatedId, name: 'Pending' },
    },
  },
  notification: {
    list: {
      id,
      user_id: relatedId,
      late_application_id: relatedId,
      title: 'Late application',
      message: 'Your late application was approved.',
      type: 'late_application',
      is_read: false,
      created_at,
      user: personWithEmail,
      lateApplication: {
        id: relatedId,
        date: '2026-01-15',
        reason: 'Traffic jam',
      },
    },
  },
  user: { list: user },
  settings: {
    form: { id, ...settings },
    created: { id, ...settings, created_at, updated_at },
  },
  dashboard: {
    departmentCount: 5,
    userCount: 42,
    holidayCount: 12,
    recentAttendances: [
      { id, ...attendance, user: { ...person, image: null } },
    ],
    recentUsers: [user],
  },
};
