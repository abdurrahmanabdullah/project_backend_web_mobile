import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_attendance_service.dart';
import '../../models/daily_attendance.dart';

class AdminAttendanceController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final attendances = <DailyAttendance>[].obs;
  final attendance = Rxn<DailyAttendance>();
  final adminAttendanceService = AdminAttendanceService();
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
      final result =
          await adminAttendanceService.index(authController.userId, params);

      attendances.value =
          (result as List).map((e) => DailyAttendance.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminAttendanceService.delete(authController.userId, id);

      attendance.value = DailyAttendance.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/attendances');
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
