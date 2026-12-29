import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/attendance/domain/entities/daily_attendance.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/dashboard/domain/usecases/get_user_dashboard_usecase.dart';

class UserDashboardController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myAttendanceCount = Rxn<int>();
  final myRecentAttendances = <DailyAttendance>[].obs;
  final _getUserDashboardUseCase = sl<GetUserDashboardUseCase>();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = (await _getUserDashboardUseCase()).getOrThrow();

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
