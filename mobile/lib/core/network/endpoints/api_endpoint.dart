/// Every API path used by the app.
abstract final class ApiEndpoint {
  static const String adminAttendances = '/admin/attendances';
  static const String adminAttendancesSearch = '/admin/attendances/search';
  static const String adminDashboard = '/admin/dashboard';
  static const String adminDepartments = '/admin/departments';
  static const String adminDepartmentsCreate = '/admin/departments/create';
  static const String adminDepartmentsEdit = '/admin/departments/edit';
  static const String adminDepartmentsSearch = '/admin/departments/search';
  static const String adminDesignations = '/admin/designations';
  static const String adminDesignationsCreate = '/admin/designations/create';
  static const String adminDesignationsEdit = '/admin/designations/edit';
  static const String adminDesignationsSearch = '/admin/designations/search';
  static const String adminHolidays = '/admin/holidays';
  static const String adminHolidaysCreate = '/admin/holidays/create';
  static const String adminHolidaysEdit = '/admin/holidays/edit';
  static const String adminHolidaysSearch = '/admin/holidays/search';
  static const String adminLateApplications = '/admin/late-applications';
  static const String adminLateApplicationsSearch =
      '/admin/late-applications/search';
  static const String adminNotifications = '/admin/notifications';
  static const String adminNotificationsSearch = '/admin/notifications/search';
  static const String adminSettings = '/admin/settings';
  static const String adminStatuses = '/admin/statuses';
  static const String adminStatusesCreate = '/admin/statuses/create';
  static const String adminStatusesEdit = '/admin/statuses/edit';
  static const String adminUsers = '/admin/users';
  static const String adminUsersSearch = '/admin/users/search';
  static const String adminWorkSchedules = '/admin/work-schedules';
  static const String adminWorkSchedulesCreate = '/admin/work-schedules/create';
  static const String adminWorkSchedulesEdit = '/admin/work-schedules/edit';
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authLogin = '/auth/login';
  static const String authProfile = '/auth/profile';
  static const String authRegister = '/auth/register';
  static const String authResetPassword = '/auth/reset-password';
  static const String authVerifyEmail = '/auth/verify-email';
  static const String userApplyLate = '/user/apply-late';
  static const String userAttendances = '/user/attendances';
  static const String userDashboard = '/user/dashboard';
  static const String userLateApplications = '/user/late-applications';
  static const String userNotifications = '/user/notifications';
  static const String userProfile = '/user/profile';
}
