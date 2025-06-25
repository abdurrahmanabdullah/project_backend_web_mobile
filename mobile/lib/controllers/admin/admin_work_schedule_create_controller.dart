import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_work_schedule_create_service.dart';
import '../../models/work_schedule.dart';

class AdminWorkScheduleCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final workSchedule = Rxn<WorkSchedule>();
  final adminWorkScheduleCreateService = AdminWorkScheduleCreateService();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final startTimeController = TextEditingController();
  final endTimeController = TextEditingController();
  final breakDurationMinutesController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
      'start_time': startTimeController.text,
      'end_time': endTimeController.text,
      'break_duration_minutes': breakDurationMinutesController.text,
    };

    try {
      isLoading.value = true;
      final result = await adminWorkScheduleCreateService.create(
          authController.userId, params);

      workSchedule.value = WorkSchedule.fromJson(result);
      nameController.clear();
      startTimeController.clear();
      endTimeController.clear();
      breakDurationMinutesController.clear();
      Get.offAllNamed('/admin/work-schedules');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    breakDurationMinutesController.dispose();
    super.onClose();
  }
}
