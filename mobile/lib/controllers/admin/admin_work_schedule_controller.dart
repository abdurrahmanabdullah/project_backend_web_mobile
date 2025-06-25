import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_work_schedule_service.dart';
import '../../models/work_schedule.dart';

class AdminWorkScheduleController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final workSchedules = <WorkSchedule>[].obs;
  final workSchedule = Rxn<WorkSchedule>();
  final adminWorkScheduleService = AdminWorkScheduleService();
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
          await adminWorkScheduleService.index(authController.userId, params);

      workSchedules.value =
          (result as List).map((e) => WorkSchedule.fromJson(e)).toList();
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
          await adminWorkScheduleService.delete(authController.userId, id);

      workSchedule.value = WorkSchedule.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/work-schedules');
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
