import 'package:get/get.dart';
import '../middleware/auth_middleware.dart';
import '../middleware/admin_middleware.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/auth/forgot_password_screen.dart';
import '../screens/auth/reset_password_screen.dart';
import '../screens/auth/verify_email_screen.dart';
import '../screens/admin/dashboard_screen.dart';
import '../screens/admin/admin_notifications_screen.dart';
import '../screens/admin/status_screen.dart';
import '../screens/admin/create_status_screen.dart';
import '../screens/admin/edit_status_screen.dart';
import '../screens/admin/late_application_screen.dart';
import '../screens/admin/user_screen.dart';
import '../screens/admin/department_screen.dart';
import '../screens/admin/create_department_screen.dart';
import '../screens/admin/edit_department_screen.dart';
import '../screens/admin/designation_screen.dart';
import '../screens/admin/create_designation_screen.dart';
import '../screens/admin/edit_designation_screen.dart';
import '../screens/admin/work_schedule_screen.dart';
import '../screens/admin/create_work_schedule_screen.dart';
import '../screens/admin/edit_work_schedule_screen.dart';
import '../screens/admin/holiday_screen.dart';
import '../screens/admin/create_holiday_screen.dart';
import '../screens/admin/edit_holiday_screen.dart';
import '../screens/admin/attendance_screen.dart';
import '../screens/admin/admin_settings_screen.dart';
import '../screens/user/user_dashboard_screen.dart';
import '../screens/user/user_notifications_screen.dart';
import '../screens/user/my_attendances_screen.dart';
import '../screens/user/my_late_applications_screen.dart';
import '../screens/user/apply_late_screen.dart';
import '../screens/user/user_profile_screen.dart';

class AppRoutes {
  static final List<GetPage> authRoutes = [
    GetPage(name: '/login', page: () => const LoginScreen()),
    GetPage(name: '/register', page: () => const RegisterScreen()),
    GetPage(name: '/forgot-password', page: () => const ForgotPasswordScreen()),
    GetPage(
      name: '/reset-password/:token',
      page: () => ResetPasswordScreen(token: Get.parameters['token'] ?? ''),
    ),
    GetPage(
      name: '/verify-email/:token',
      page: () => VerifyEmailScreen(token: Get.parameters['token'] ?? ''),
    ),
  ];

  static final List<GetPage> publicRoutes = [];

  static final List<GetPage> userRoutes = [
    GetPage(
      name: '/user/dashboard',
      page: () => const UserDashboardScreen(),
    ),
    GetPage(
      name: '/user/notifications',
      page: () => const UserNotificationsScreen(),
    ),
    GetPage(
      name: '/user/attendances',
      page: () => const UserMyAttendancesScreen(),
    ),
    GetPage(
      name: '/user/late-applications',
      page: () => const UserMyLateApplicationsScreen(),
    ),
    GetPage(
      name: '/user/apply-late',
      page: () => const UserApplyLateScreen(),
    ),
    GetPage(
      name: '/user/profile',
      page: () => const UserProfileScreen(),
    ),
  ];

  static final List<GetPage> adminRoutes = [
    GetPage(
      name: '/admin/dashboard',
      page: () => const AdminDashboardScreen(),
    ),
    GetPage(
      name: '/admin/notifications',
      page: () => const AdminNotificationsScreen(),
    ),
    GetPage(
      name: '/admin/statuses',
      page: () => const AdminStatusesScreen(),
    ),
    GetPage(
      name: '/admin/statuses/create',
      page: () => const AdminApplicationStatusCreateScreen(),
    ),
    GetPage(
      name: '/admin/statuses/edit/:id',
      page: () =>
          AdminApplicationStatusEditScreen(id: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/admin/late-applications',
      page: () => const AdminLateApplicationsScreen(),
    ),
    GetPage(
      name: '/admin/users',
      page: () => const AdminUsersScreen(),
    ),
    GetPage(
      name: '/admin/departments',
      page: () => const AdminDepartmentsScreen(),
    ),
    GetPage(
      name: '/admin/departments/create',
      page: () => const AdminDepartmentsCreateScreen(),
    ),
    GetPage(
      name: '/admin/departments/edit/:id',
      page: () => AdminDepartmentsEditScreen(id: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/admin/designations',
      page: () => const AdminDesignationsScreen(),
    ),
    GetPage(
      name: '/admin/designations/create',
      page: () => const AdminDesignationCreateScreen(),
    ),
    GetPage(
      name: '/admin/designations/edit/:id',
      page: () => AdminDesignationEditScreen(id: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/admin/work-schedules',
      page: () => const AdminWorkSchedulesScreen(),
    ),
    GetPage(
      name: '/admin/work-schedules/create',
      page: () => const AdminWorkSchedulesCreateScreen(),
    ),
    GetPage(
      name: '/admin/work-schedules/edit/:id',
      page: () => AdminWorkSchedulesEditScreen(id: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/admin/holidays',
      page: () => const AdminHolidaysScreen(),
    ),
    GetPage(
      name: '/admin/holidays/create',
      page: () => const AdminHolidaysCreateScreen(),
    ),
    GetPage(
      name: '/admin/holidays/edit/:id',
      page: () => AdminHolidaysEditScreen(id: Get.parameters['id'] ?? ''),
    ),
    GetPage(
      name: '/admin/attendances',
      page: () => const AdminDailyAttendancesScreen(),
    ),
    GetPage(
      name: '/admin/settings',
      page: () => const AdminSettingsScreen(),
    ),
  ];

  static final List<GetPage> allRoutes = [
    ...authRoutes,
    ...publicRoutes,
    ...userRoutes.map((route) => GetPage(
          name: route.name,
          page: route.page,
          middlewares: [...(route.middlewares ?? []), AuthMiddleware()],
        )),
    ...adminRoutes.map((route) => GetPage(
          name: route.name,
          page: route.page,
          middlewares: [
            ...(route.middlewares ?? []),
            AuthMiddleware(),
            AdminMiddleware()
          ],
        )),
  ];
}
