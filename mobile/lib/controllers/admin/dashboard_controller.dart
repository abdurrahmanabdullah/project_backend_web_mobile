import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/dashboard_service.dart';
import '../../models/department.dart';
import '../../models/daily_attendance.dart';
import '../../models/user.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/dashboard_service.dart';
import '../../models/department.dart';
import '../../models/daily_attendance.dart';
import '../../models/late_application.dart';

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
  final dashboardService = DashboardService();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = await dashboardService.index(authController.userId);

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
//   final dashboardService = DashboardService();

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
