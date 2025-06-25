import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_dashboard_service.dart';
import '../../models/daily_attendance.dart';

class UserDashboardController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myAttendanceCount = Rxn<int>();
  final myRecentAttendances = <DailyAttendance>[].obs;
  final userDashboardService = UserDashboardService();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = await userDashboardService.index();

      myAttendanceCount.value = result['myAttendanceCount'];

      myRecentAttendances.value = (result['myRecentAttendances'] as List)
          .map((e) => DailyAttendance.fromJson(e))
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
