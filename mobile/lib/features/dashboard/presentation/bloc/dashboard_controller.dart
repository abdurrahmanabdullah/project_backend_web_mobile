import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/attendance/domain/entities/daily_attendance.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_admin_dashboard_usecase.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class DashboardController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final departmentCount = Rxn<int>();
  final userCount = Rxn<int>();
  final workScheduleCount = Rxn<int>();
  final holidayCount = Rxn<int>();
  final attendanceToday = Rxn<Department>();
  final recentAttendances = <DailyAttendance>[].obs;
  final pendingApplications = <LateApplication>[].obs;
  final _getAdminDashboardUseCase = sl<GetAdminDashboardUseCase>();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result =
          (await _getAdminDashboardUseCase(authController.userId)).getOrThrow();

      departmentCount.value = result['departmentCount'];
      userCount.value = result['userCount'];
      workScheduleCount.value = result['workScheduleCount'];
      holidayCount.value = result['holidayCount'];
      attendanceToday.value = Department.fromJson(result['attendanceToday']);

      recentAttendances.value = (result['recentAttendances'] as List)
          .map((e) => DailyAttendance.fromJson(e))
          .toList();

      pendingApplications.value = (result['pendingApplications'] as List)
          .map((e) => LateApplication.fromJson(e))
          .toList();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}

// class DashboardController extends GetxController {
//   final isLoading = false.obs;
//   final authController = Get.find<AuthController>();

//   final departmentCount = Rxn<int>();
//   final userCount = Rxn<int>();
//   final holidayCount = Rxn<int>();
//   final recentAttendances = <DailyAttendance>[].obs;
//   final recentUsers = <User>[].obs;
//   final dashboardService = DashboardRemoteDataSource();

//   Future<void> index() async {
//     try {
//       isLoading.value = true;
//       final result = await dashboardService.index(authController.userId);

//       departmentCount.value = result['departmentCount'];
//       userCount.value = result['userCount'];
//       holidayCount.value = result['holidayCount'];

//       recentAttendances.value = (result['recentAttendances'] as List)
//           .map((e) => DailyAttendance.fromJson(e))
//           .toList();

//       recentUsers.value =
//           (result['recentUsers'] as List).map((e) => User.fromJson(e)).toList();
//     } catch (e) {
//       Get.snackbar('Error', e.toString());
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   Future<void> delete(String id) async {
//     try {
//       isLoading.value = true;
//       // Add your delete logic here
//       // await dashboardService.delete(id);
//       Get.snackbar('Success', 'Item deleted successfully');
//       await index(); // Refresh the list
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   @override
//   void onClose() {
//     super.onClose();
//   }
// }
