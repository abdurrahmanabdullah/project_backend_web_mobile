import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/attendance/domain/entities/daily_attendance.dart';
import 'package:flutterbase/features/attendance/domain/usecases/get_my_attendances_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class UserAttendanceController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myAttendances = <DailyAttendance>[].obs;
  final _getMyAttendancesUseCase = sl<GetMyAttendancesUseCase>();
  final indexFormKey = GlobalKey<FormState>();
  final pageController = TextEditingController();
  final limitController = TextEditingController();

  Future<void> index() async {
    final params = {
      'page': pageController.text,
      'limit': limitController.text,
    };

    try {
      isLoading.value = true;
      final result = (await _getMyAttendancesUseCase(params)).getOrThrow();

      myAttendances.value =
          (result as List).map((e) => DailyAttendance.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    limitController.dispose();
    super.onClose();
  }
}
