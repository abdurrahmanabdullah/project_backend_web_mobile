import 'package:get/get.dart';

import 'package:flutterbase/core/services/credential_service.dart';
import 'package:flutterbase/features/attendance/data/datasources/admin_attendance_remote_data_source.dart';
import 'package:flutterbase/features/attendance/data/datasources/user_attendance_remote_data_source.dart';
import 'package:flutterbase/features/attendance/data/repositories/attendance_repository_impl.dart';
import 'package:flutterbase/features/attendance/domain/repositories/attendance_repository.dart';
import 'package:flutterbase/features/attendance/domain/usecases/delete_attendance_usecase.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_attendances_usecase.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_my_attendances_usecase.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutterbase/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_token_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';
import 'package:flutterbase/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:flutterbase/features/dashboard/data/datasources/user_dashboard_remote_data_source.dart';
import 'package:flutterbase/features/dashboard/data/repositories/dashboard_repository_impl.dart';
import 'package:flutterbase/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_admin_dashboard_usecase.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_user_dashboard_usecase.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_create_remote_data_source.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_edit_remote_data_source.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_remote_data_source.dart';
import 'package:flutterbase/features/department/data/repositories/department_repository_impl.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';
import 'package:flutterbase/features/department/domain/usecases/create_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/delete_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/get_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/get_departments_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/update_department_usecase.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_create_remote_data_source.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_edit_remote_data_source.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_remote_data_source.dart';
import 'package:flutterbase/features/designation/data/repositories/designation_repository_impl.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';
import 'package:flutterbase/features/designation/domain/usecases/create_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/delete_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_create_data_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designations_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/update_designation_usecase.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_create_remote_data_source.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_edit_remote_data_source.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_remote_data_source.dart';
import 'package:flutterbase/features/holiday/data/repositories/holiday_repository_impl.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';
import 'package:flutterbase/features/holiday/domain/usecases/create_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/delete_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/get_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/get_holidays_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/update_holiday_usecase.dart';
import 'package:flutterbase/features/late_application/data/datasources/admin_late_application_remote_data_source.dart';
import 'package:flutterbase/features/late_application/data/datasources/user_apply_late_remote_data_source.dart';
import 'package:flutterbase/features/late_application/data/datasources/user_late_application_remote_data_source.dart';
import 'package:flutterbase/features/late_application/data/repositories/late_application_repository_impl.dart';
import 'package:flutterbase/features/late_application/domain/repositories/late_application_repository.dart';
import 'package:flutterbase/features/late_application/domain/usecases/apply_late_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/delete_late_application_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_late_applications_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_my_late_applications_usecase.dart';
import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/data/repositories/laundry_repository_impl.dart';
import 'package:flutterbase/features/laundry/domain/repositories/laundry_repository.dart';
import 'package:flutterbase/features/laundry/domain/usecases/get_laundry_data_usecase.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';
import 'package:flutterbase/features/notifications/data/datasources/admin_notification_remote_data_source.dart';
import 'package:flutterbase/features/notifications/data/datasources/user_notification_remote_data_source.dart';
import 'package:flutterbase/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:flutterbase/features/notifications/domain/repositories/notification_repository.dart';
import 'package:flutterbase/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_my_notifications_usecase.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:flutterbase/features/profile/data/datasources/user_profile_remote_data_source.dart';
import 'package:flutterbase/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:flutterbase/features/profile/domain/repositories/profile_repository.dart';
import 'package:flutterbase/features/profile/domain/usecases/get_user_profile_usecase.dart';
import 'package:flutterbase/features/profile/domain/usecases/update_user_profile_usecase.dart';
import 'package:flutterbase/features/settings/data/datasources/admin_settings_remote_data_source.dart';
import 'package:flutterbase/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:flutterbase/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutterbase/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:flutterbase/features/settings/domain/usecases/save_settings_usecase.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_create_remote_data_source.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_edit_remote_data_source.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_remote_data_source.dart';
import 'package:flutterbase/features/status/data/repositories/status_repository_impl.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';
import 'package:flutterbase/features/status/domain/usecases/create_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/delete_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/get_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/get_statuses_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/update_status_usecase.dart';
import 'package:flutterbase/features/user/data/datasources/admin_user_remote_data_source.dart';
import 'package:flutterbase/features/user/data/repositories/user_repository_impl.dart';
import 'package:flutterbase/features/user/domain/repositories/user_repository.dart';
import 'package:flutterbase/features/user/domain/usecases/delete_user_usecase.dart';
import 'package:flutterbase/features/user/domain/usecases/get_users_usecase.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_create_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_edit_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/data/repositories/work_schedule_repository_impl.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/create_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/delete_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedules_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/update_work_schedule_usecase.dart';

/// Service locator: `sl<MyClass>()` returns any class registered below.
T sl<T>() => Get.find<T>();

void _lazy<T>(T Function() builder) => Get.lazyPut<T>(builder, fenix: true);

/// Wires data sources -> repositories -> use cases. Call once before `runApp`.
void initDependencies() {
  _lazy(() => const CredentialService());

  _initAuth();
  _initAttendance();
  _initDashboard();
  _initDepartment();
  _initDesignation();
  _initHoliday();
  _initLateApplication();
  _initLaundry();
  _initNotifications();
  _initProfile();
  _initSettings();
  _initStatus();
  _initUser();
  _initWorkSchedule();
}

void _initAuth() {
  _lazy(() => AuthRemoteDataSource());
  _lazy(() => AuthLocalDataSource(sl()));
  _lazy<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));
  _lazy(() => LoginUseCase(sl()));
  _lazy(() => RegisterUseCase(sl()));
  _lazy(() => ForgotPasswordUseCase(sl()));
  _lazy(() => ResetPasswordUseCase(sl()));
  _lazy(() => VerifyEmailUseCase(sl()));
  _lazy(() => LogoutUseCase(sl()));
  _lazy(() => GetTokenUseCase(sl()));
  _lazy(() => GetProfileUseCase(sl()));
}

void _initAttendance() {
  _lazy(() => AdminAttendanceRemoteDataSource());
  _lazy(() => UserAttendanceRemoteDataSource());
  _lazy<AttendanceRepository>(() => AttendanceRepositoryImpl(sl(), sl()));
  _lazy(() => GetAttendancesUseCase(sl()));
  _lazy(() => DeleteAttendanceUseCase(sl()));
  _lazy(() => GetMyAttendancesUseCase(sl()));
}

void _initDashboard() {
  _lazy(() => DashboardRemoteDataSource());
  _lazy(() => UserDashboardRemoteDataSource());
  _lazy<DashboardRepository>(() => DashboardRepositoryImpl(sl(), sl()));
  _lazy(() => GetAdminDashboardUseCase(sl()));
  _lazy(() => GetUserDashboardUseCase(sl()));
}

void _initDepartment() {
  _lazy(() => AdminDepartmentRemoteDataSource());
  _lazy(() => AdminDepartmentCreateRemoteDataSource());
  _lazy(() => AdminDepartmentEditRemoteDataSource());
  _lazy<DepartmentRepository>(() => DepartmentRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetDepartmentsUseCase(sl()));
  _lazy(() => DeleteDepartmentUseCase(sl()));
  _lazy(() => CreateDepartmentUseCase(sl()));
  _lazy(() => GetDepartmentUseCase(sl()));
  _lazy(() => UpdateDepartmentUseCase(sl()));
}

void _initDesignation() {
  _lazy(() => AdminDesignationRemoteDataSource());
  _lazy(() => AdminDesignationCreateRemoteDataSource());
  _lazy(() => AdminDesignationEditRemoteDataSource());
  _lazy<DesignationRepository>(
      () => DesignationRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetDesignationsUseCase(sl()));
  _lazy(() => DeleteDesignationUseCase(sl()));
  _lazy(() => CreateDesignationUseCase(sl()));
  _lazy(() => GetDesignationUseCase(sl()));
  _lazy(() => UpdateDesignationUseCase(sl()));
  _lazy(() => GetDesignationCreateDataUseCase(sl()));
}

void _initHoliday() {
  _lazy(() => AdminHolidayRemoteDataSource());
  _lazy(() => AdminHolidayCreateRemoteDataSource());
  _lazy(() => AdminHolidayEditRemoteDataSource());
  _lazy<HolidayRepository>(() => HolidayRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetHolidaysUseCase(sl()));
  _lazy(() => DeleteHolidayUseCase(sl()));
  _lazy(() => CreateHolidayUseCase(sl()));
  _lazy(() => GetHolidayUseCase(sl()));
  _lazy(() => UpdateHolidayUseCase(sl()));
}

void _initLateApplication() {
  _lazy(() => AdminLateApplicationRemoteDataSource());
  _lazy(() => UserLateApplicationRemoteDataSource());
  _lazy(() => UserApplyLateRemoteDataSource());
  _lazy<LateApplicationRepository>(
      () => LateApplicationRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetLateApplicationsUseCase(sl()));
  _lazy(() => DeleteLateApplicationUseCase(sl()));
  _lazy(() => GetMyLateApplicationsUseCase(sl()));
  _lazy(() => ApplyLateUseCase(sl()));
}

void _initLaundry() {
  _lazy(() => LaundryDummyDataSource());
  _lazy<LaundryRepository>(() => LaundryRepositoryImpl(sl()));
  _lazy(() => GetLaundryDataUseCase(sl()));
  // Stays alive, so changes to the sample data survive leaving the pages
  Get.put(LaundryController(sl()), permanent: true);
}

void _initNotifications() {
  _lazy(() => AdminNotificationRemoteDataSource());
  _lazy(() => UserNotificationRemoteDataSource());
  _lazy<NotificationRepository>(() => NotificationRepositoryImpl(sl(), sl()));
  _lazy(() => GetNotificationsUseCase(sl()));
  _lazy(() => DeleteNotificationUseCase(sl()));
  _lazy(() => GetMyNotificationsUseCase(sl()));
}

void _initProfile() {
  _lazy(() => UserProfileRemoteDataSource());
  _lazy<ProfileRepository>(() => ProfileRepositoryImpl(sl()));
  _lazy(() => GetUserProfileUseCase(sl()));
  _lazy(() => UpdateUserProfileUseCase(sl()));
}

void _initSettings() {
  _lazy(() => AdminSettingsRemoteDataSource());
  _lazy<SettingsRepository>(() => SettingsRepositoryImpl(sl()));
  _lazy(() => GetSettingsUseCase(sl()));
  _lazy(() => SaveSettingsUseCase(sl()));
}

void _initStatus() {
  _lazy(() => AdminStatusRemoteDataSource());
  _lazy(() => AdminStatusCreateRemoteDataSource());
  _lazy(() => AdminStatusEditRemoteDataSource());
  _lazy<StatusRepository>(() => StatusRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetStatusesUseCase(sl()));
  _lazy(() => DeleteStatusUseCase(sl()));
  _lazy(() => CreateStatusUseCase(sl()));
  _lazy(() => GetStatusUseCase(sl()));
  _lazy(() => UpdateStatusUseCase(sl()));
}

void _initUser() {
  _lazy(() => AdminUserRemoteDataSource());
  _lazy<UserRepository>(() => UserRepositoryImpl(sl()));
  _lazy(() => GetUsersUseCase(sl()));
  _lazy(() => DeleteUserUseCase(sl()));
}

void _initWorkSchedule() {
  _lazy(() => AdminWorkScheduleRemoteDataSource());
  _lazy(() => AdminWorkScheduleCreateRemoteDataSource());
  _lazy(() => AdminWorkScheduleEditRemoteDataSource());
  _lazy<WorkScheduleRepository>(
      () => WorkScheduleRepositoryImpl(sl(), sl(), sl()));
  _lazy(() => GetWorkSchedulesUseCase(sl()));
  _lazy(() => DeleteWorkScheduleUseCase(sl()));
  _lazy(() => CreateWorkScheduleUseCase(sl()));
  _lazy(() => GetWorkScheduleUseCase(sl()));
  _lazy(() => UpdateWorkScheduleUseCase(sl()));
}
