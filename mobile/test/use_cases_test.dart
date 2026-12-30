import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/attendance/domain/usecases/delete_attendance_usecase.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_attendances_usecase.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_my_attendances_usecase.dart';
import 'package:flutterbase/features/attendance/presentation/bloc/admin_attendance_controller.dart';
import 'package:flutterbase/features/attendance/presentation/bloc/user_attendance_controller.dart';
import 'package:flutterbase/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_token_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_admin_dashboard_usecase.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_user_dashboard_usecase.dart';
import 'package:flutterbase/features/dashboard/presentation/bloc/dashboard_controller.dart';
import 'package:flutterbase/features/dashboard/presentation/bloc/user_dashboard_controller.dart';
import 'package:flutterbase/features/department/domain/usecases/create_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/delete_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/get_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/get_departments_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/update_department_usecase.dart';
import 'package:flutterbase/features/department/presentation/bloc/admin_department_controller.dart';
import 'package:flutterbase/features/department/presentation/bloc/admin_department_create_controller.dart';
import 'package:flutterbase/features/department/presentation/bloc/admin_department_edit_controller.dart';
import 'package:flutterbase/features/designation/domain/usecases/create_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/delete_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_create_data_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designations_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/update_designation_usecase.dart';
import 'package:flutterbase/features/designation/presentation/bloc/admin_designation_controller.dart';
import 'package:flutterbase/features/designation/presentation/bloc/admin_designation_create_controller.dart';
import 'package:flutterbase/features/designation/presentation/bloc/admin_designation_edit_controller.dart';
import 'package:flutterbase/features/holiday/domain/usecases/create_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/delete_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/get_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/get_holidays_usecase.dart';
import 'package:flutterbase/features/holiday/domain/usecases/update_holiday_usecase.dart';
import 'package:flutterbase/features/holiday/presentation/bloc/admin_holiday_controller.dart';
import 'package:flutterbase/features/holiday/presentation/bloc/admin_holiday_create_controller.dart';
import 'package:flutterbase/features/holiday/presentation/bloc/admin_holiday_edit_controller.dart';
import 'package:flutterbase/features/late_application/domain/usecases/apply_late_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/delete_late_application_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_late_applications_usecase.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_my_late_applications_usecase.dart';
import 'package:flutterbase/features/late_application/presentation/bloc/admin_late_application_controller.dart';
import 'package:flutterbase/features/late_application/presentation/bloc/user_apply_late_controller.dart';
import 'package:flutterbase/features/late_application/presentation/bloc/user_late_application_controller.dart';
import 'package:flutterbase/features/notifications/domain/usecases/delete_notification_usecase.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_my_notifications_usecase.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_notifications_usecase.dart';
import 'package:flutterbase/features/notifications/presentation/bloc/admin_notification_controller.dart';
import 'package:flutterbase/features/notifications/presentation/bloc/user_notification_controller.dart';
import 'package:flutterbase/features/profile/domain/usecases/get_user_profile_usecase.dart';
import 'package:flutterbase/features/profile/domain/usecases/update_user_profile_usecase.dart';
import 'package:flutterbase/features/profile/presentation/bloc/user_profile_controller.dart';
import 'package:flutterbase/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:flutterbase/features/settings/domain/usecases/save_settings_usecase.dart';
import 'package:flutterbase/features/settings/presentation/bloc/admin_settings_controller.dart';
import 'package:flutterbase/features/status/domain/usecases/create_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/delete_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/get_status_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/get_statuses_usecase.dart';
import 'package:flutterbase/features/status/domain/usecases/update_status_usecase.dart';
import 'package:flutterbase/features/status/presentation/bloc/admin_status_controller.dart';
import 'package:flutterbase/features/status/presentation/bloc/admin_status_create_controller.dart';
import 'package:flutterbase/features/status/presentation/bloc/admin_status_edit_controller.dart';
import 'package:flutterbase/features/user/domain/usecases/delete_user_usecase.dart';
import 'package:flutterbase/features/user/domain/usecases/get_users_usecase.dart';
import 'package:flutterbase/features/user/presentation/bloc/admin_user_controller.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/create_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/delete_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedules_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/update_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/presentation/bloc/admin_work_schedule_controller.dart';
import 'package:flutterbase/features/work_schedule/presentation/bloc/admin_work_schedule_create_controller.dart';
import 'package:flutterbase/features/work_schedule/presentation/bloc/admin_work_schedule_edit_controller.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final requests = <http.Request>[];
  late http.Response response;

  Future<T> run<T>(Future<T> Function() body) => http.runWithClient(
        body,
        () => MockClient((request) async {
          requests.add(request);
          return response;
        }),
      );

  setUp(() {
    requests.clear();
    response = http.Response('{"message": "ok"}', 200);
    FlutterSecureStorage.setMockInitialValues({'access_token': 'abc'});
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://api.test/api');
    initDependencies();
  });

  tearDown(Get.reset);

  // Expected request -> use case call.
  final cases = <(String, Future<Either<FailureModel, dynamic>> Function())>[
    (
      'GET admin/departments?k=v',
      () => sl<GetDepartmentsUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/departments/7',
      () => sl<DeleteDepartmentUseCase>()('u1', '7')
    ),
    (
      'POST admin/departments/create',
      () => sl<CreateDepartmentUseCase>()('u1', {'k': 'v'})
    ),
    (
      'GET admin/departments/edit/7',
      () => sl<GetDepartmentUseCase>()('u1', '7')
    ),
    (
      'PUT admin/departments/edit/7',
      () => sl<UpdateDepartmentUseCase>()('u1', '7', {'k': 'v'})
    ),
    (
      'GET admin/designations?k=v',
      () => sl<GetDesignationsUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/designations/7',
      () => sl<DeleteDesignationUseCase>()('u1', '7')
    ),
    (
      'POST admin/designations',
      () => sl<CreateDesignationUseCase>()('u1', {'k': 'v'})
    ),
    (
      'GET admin/designations/edit/7',
      () => sl<GetDesignationUseCase>()('u1', '7')
    ),
    (
      'PUT admin/designations/edit/7',
      () => sl<UpdateDesignationUseCase>()('u1', '7', {'k': 'v'})
    ),
    (
      'GET admin/designations/create',
      () => sl<GetDesignationCreateDataUseCase>()('u1')
    ),
    (
      'GET admin/holidays?k=v',
      () => sl<GetHolidaysUseCase>()('u1', {'k': 'v'})
    ),
    ('DELETE admin/holidays/7', () => sl<DeleteHolidayUseCase>()('u1', '7')),
    (
      'POST admin/holidays/create',
      () => sl<CreateHolidayUseCase>()('u1', {'k': 'v'})
    ),
    ('GET admin/holidays/edit/7', () => sl<GetHolidayUseCase>()('u1', '7')),
    (
      'PUT admin/holidays/edit/7',
      () => sl<UpdateHolidayUseCase>()('u1', '7', {'k': 'v'})
    ),
    ('GET admin/statuses?k=v', () => sl<GetStatusesUseCase>()('u1', {'k': 'v'})),
    ('DELETE admin/statuses/7', () => sl<DeleteStatusUseCase>()('u1', '7')),
    (
      'POST admin/statuses/create',
      () => sl<CreateStatusUseCase>()('u1', {'k': 'v'})
    ),
    ('GET admin/statuses/edit/7', () => sl<GetStatusUseCase>()('u1', '7')),
    (
      'PUT admin/statuses/edit/7',
      () => sl<UpdateStatusUseCase>()('u1', '7', {'k': 'v'})
    ),
    (
      'GET admin/work-schedules?k=v',
      () => sl<GetWorkSchedulesUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/work-schedules/7',
      () => sl<DeleteWorkScheduleUseCase>()('u1', '7')
    ),
    (
      'POST admin/work-schedules/create',
      () => sl<CreateWorkScheduleUseCase>()('u1', {'k': 'v'})
    ),
    (
      'GET admin/work-schedules/edit/7',
      () => sl<GetWorkScheduleUseCase>()('u1', '7')
    ),
    (
      'PUT admin/work-schedules/edit/7',
      () => sl<UpdateWorkScheduleUseCase>()('u1', '7', {'k': 'v'})
    ),
    (
      'GET admin/attendances?k=v',
      () => sl<GetAttendancesUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/attendances/7',
      () => sl<DeleteAttendanceUseCase>()('u1', '7')
    ),
    (
      'GET admin/late-applications?k=v',
      () => sl<GetLateApplicationsUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/late-applications/7',
      () => sl<DeleteLateApplicationUseCase>()('u1', '7')
    ),
    (
      'GET admin/notifications?k=v',
      () => sl<GetNotificationsUseCase>()('u1', {'k': 'v'})
    ),
    (
      'DELETE admin/notifications/7',
      () => sl<DeleteNotificationUseCase>()('u1', '7')
    ),
    ('GET admin/users?k=v', () => sl<GetUsersUseCase>()('u1', {'k': 'v'})),
    ('DELETE admin/users/7', () => sl<DeleteUserUseCase>()('u1', '7')),
    ('GET user/attendances?k=v', () => sl<GetMyAttendancesUseCase>()({'k': 'v'})),
    (
      'GET user/late-applications?k=v',
      () => sl<GetMyLateApplicationsUseCase>()({'k': 'v'})
    ),
    (
      'GET user/notifications?k=v',
      () => sl<GetMyNotificationsUseCase>()({'k': 'v'})
    ),
    ('POST user/apply-late', () => sl<ApplyLateUseCase>()({'k': 'v'})),
    ('GET user/profile', () => sl<GetUserProfileUseCase>()()),
    ('POST user/profile', () => sl<UpdateUserProfileUseCase>()({'k': 'v'})),
    ('GET admin/dashboard', () => sl<GetAdminDashboardUseCase>()('u1')),
    ('GET user/dashboard', () => sl<GetUserDashboardUseCase>()()),
    ('GET admin/settings', () => sl<GetSettingsUseCase>()('u1')),
    ('POST admin/settings', () => sl<SaveSettingsUseCase>()('u1', {'k': 'v'})),
    ('POST auth/forgot-password', () => sl<ForgotPasswordUseCase>()('a@b.c')),
    ('POST auth/reset-password', () => sl<ResetPasswordUseCase>()('t', 'a@b.c', 'p')),
    ('POST auth/verify-email', () => sl<VerifyEmailUseCase>()('u1', 't')),
    ('POST auth/register', () => sl<RegisterUseCase>()('n', 'a@b.c', 'p')),
  ];

  for (final (expected, call) in cases) {
    test(expected, () async {
      final result = await run(call);

      expect(result.fold((failure) => failure.message, (_) => null), isNull);
      final request = requests.single;
      expect(
        '${request.method} ${request.url}',
        expected.replaceFirst(' ', ' http://api.test/api/'),
      );
      expect(request.headers['Authorization'], 'Bearer abc');
      if (expected.contains('admin/') && request.body.isNotEmpty) {
        expect(json.decode(request.body), {'k': 'v'});
      }
    });
  }

  test('a list keeps the total number of records for the page buttons', () async {
    response = http.Response('[{"id": "1"}]', 200, headers: {
      'x-total-count': '12',
    });

    final result = await run(
        () => sl<GetDepartmentsUseCase>()('u1', {'search': 'a b', 'page': ''}));

    expect(result.getOrThrow()['total'], 12);
    expect(requests.single.url.query, 'search=a+b');
  });

  test('login stores the session, logout clears it', () async {
    FlutterSecureStorage.setMockInitialValues({});
    response = http.Response(
      json.encode({
        'tokens': {'accessToken': 'new-token', 'refresh_token': 'r'},
        'user': {'id': 'u1', 'name': 'N', 'email': 'a@b.c', 'role': 'admin'},
      }),
      200,
    );

    final user =
        (await run(() => sl<LoginUseCase>()('a@b.c', 'p'))).getOrThrow();

    expect(user.role, 'admin');
    expect((await sl<GetTokenUseCase>()()).getOrThrow(), 'new-token');

    await sl<LogoutUseCase>()();
    expect((await sl<GetTokenUseCase>()()).getOrThrow(), isNull);
  });

  test('an answer that is not JSON gives a readable error', () async {
    response = http.Response('<html>', 502);

    final result = await run(() => sl<GetProfileUseCase>()());

    expect(result.getOrThrow, throwsA(predicate((e) => '$e'.contains('502'))));
  });

  test('a server error surfaces as its plain message', () async {
    response = http.Response('{"message": "Not allowed"}', 403);

    final result = await run(() => sl<GetProfileUseCase>()());

    expect(result, isA<Left>());
    expect(
      result.getOrThrow,
      throwsA(predicate((e) => e.toString() == 'Not allowed')),
    );
  });

  test('every controller resolves its use cases', () {
    FlutterSecureStorage.setMockInitialValues({});
    Get.put(AuthController(), permanent: true);
    for (final create in <GetxController Function()>[
      AdminAttendanceController.new,
      UserAttendanceController.new,
      DashboardController.new,
      UserDashboardController.new,
      AdminDepartmentController.new,
      AdminDepartmentCreateController.new,
      AdminDepartmentEditController.new,
      AdminDesignationController.new,
      AdminDesignationCreateController.new,
      AdminDesignationEditController.new,
      AdminHolidayController.new,
      AdminHolidayCreateController.new,
      AdminHolidayEditController.new,
      AdminLateApplicationController.new,
      UserApplyLateController.new,
      UserLateApplicationController.new,
      AdminNotificationController.new,
      UserNotificationController.new,
      UserProfileController.new,
      AdminSettingsController.new,
      AdminStatusController.new,
      AdminStatusCreateController.new,
      AdminStatusEditController.new,
      AdminUserController.new,
      AdminWorkScheduleController.new,
      AdminWorkScheduleCreateController.new,
      AdminWorkScheduleEditController.new,
    ]) {
      expect(create, returnsNormally);
    }
  });
}
