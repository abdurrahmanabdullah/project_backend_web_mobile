import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_attendance_service.dart';
import '../../models/daily_attendance.dart';

class UserAttendanceController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myAttendances = <DailyAttendance>[].obs;
  final userAttendanceService = UserAttendanceService();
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
      final result = await userAttendanceService.index(params);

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
