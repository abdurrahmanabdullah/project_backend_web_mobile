import 'package:get/get.dart';

import 'package:flutterbase/features/attendance/presentation/pages/attendance_page.dart';
import 'package:flutterbase/features/attendance/presentation/pages/my_attendances_page.dart';
import 'package:flutterbase/features/dashboard/presentation/pages/dashboard_page.dart';
import 'package:flutterbase/features/dashboard/presentation/pages/user_dashboard_page.dart';
import 'package:flutterbase/features/department/presentation/pages/department_page.dart';
import 'package:flutterbase/features/designation/presentation/pages/designation_page.dart';
import 'package:flutterbase/features/holiday/presentation/pages/holiday_page.dart';
import 'package:flutterbase/features/late_application/presentation/pages/apply_late_page.dart';
import 'package:flutterbase/features/late_application/presentation/pages/late_application_page.dart';
import 'package:flutterbase/features/late_application/presentation/pages/my_late_applications_page.dart';
import 'package:flutterbase/features/notifications/presentation/pages/admin_notifications_page.dart';
import 'package:flutterbase/features/notifications/presentation/pages/user_notifications_page.dart';
import 'package:flutterbase/features/profile/presentation/pages/user_profile_page.dart';
import 'package:flutterbase/features/settings/presentation/pages/admin_settings_page.dart';
import 'package:flutterbase/features/status/presentation/pages/status_page.dart';
import 'package:flutterbase/features/user/presentation/pages/user_page.dart';
import 'package:flutterbase/features/work_schedule/presentation/pages/work_schedule_page.dart';

final List<GetPage> userShellRoutes = [
  GetPage(
    name: '/user/dashboard',
    page: () => const UserDashboardPage(),
  ),
  GetPage(
    name: '/user/notifications',
    page: () => const UserNotificationsPage(),
  ),
  GetPage(
    name: '/user/attendances',
    page: () => const UserMyAttendancesPage(),
  ),
  GetPage(
    name: '/user/late-applications',
    page: () => const UserMyLateApplicationsPage(),
  ),
  GetPage(
    name: '/user/apply-late',
    page: () => const UserApplyLatePage(),
  ),
  GetPage(
    name: '/user/profile',
    page: () => const UserProfilePage(),
  ),
];

final List<GetPage> adminShellRoutes = [
  GetPage(
    name: '/admin/dashboard',
    page: () => const AdminDashboardPage(),
  ),
  GetPage(
    name: '/admin/notifications',
    page: () => const AdminNotificationsPage(),
  ),
  GetPage(
    name: '/admin/statuses',
    page: () => const AdminStatusesPage(),
  ),
  GetPage(
    name: '/admin/late-applications',
    page: () => const AdminLateApplicationsPage(),
  ),
  GetPage(
    name: '/admin/users',
    page: () => const AdminUsersPage(),
  ),
  GetPage(
    name: '/admin/departments',
    page: () => const AdminDepartmentsPage(),
  ),
  GetPage(
    name: '/admin/designations',
    page: () => const AdminDesignationsPage(),
  ),
  GetPage(
    name: '/admin/work-schedules',
    page: () => const AdminWorkSchedulesPage(),
  ),
  GetPage(
    name: '/admin/holidays',
    page: () => const AdminHolidaysPage(),
  ),
  GetPage(
    name: '/admin/attendances',
    page: () => const AdminDailyAttendancesPage(),
  ),
  GetPage(
    name: '/admin/settings',
    page: () => const AdminSettingsPage(),
  ),
];
