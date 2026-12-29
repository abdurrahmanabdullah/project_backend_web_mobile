import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/work_schedule/domain/entities/work_schedule.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/get_work_schedule_usecase.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/update_work_schedule_usecase.dart';

class AdminWorkScheduleEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final workSchedule = Rxn<WorkSchedule>();
  final _getWorkScheduleUseCase = sl<GetWorkScheduleUseCase>();
  final _updateWorkScheduleUseCase = sl<UpdateWorkScheduleUseCase>();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final startTimeController = TextEditingController();
  final endTimeController = TextEditingController();
  final breakDurationMinutesController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result = (await _getWorkScheduleUseCase(authController.userId, id))
          .getOrThrow();

      workSchedule.value = WorkSchedule.fromJson(result);
      nameController.text = workSchedule.value?.name ?? '';
      startTimeController.text = workSchedule.value?.startTime ?? '';
      endTimeController.text = workSchedule.value?.endTime ?? '';
      breakDurationMinutesController.text =
          workSchedule.value?.breakDurationMinutes ?? '';
      nameController.clear();
      startTimeController.clear();
      endTimeController.clear();
      breakDurationMinutesController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> edit(String id) async {
    final params = {
      'name': nameController.text,
      'start_time': startTimeController.text,
      'end_time': endTimeController.text,
      'break_duration_minutes': breakDurationMinutesController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _updateWorkScheduleUseCase(authController.userId, id, params))
              .getOrThrow();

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

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      // Add your delete logic here
      // await adminWorkScheduleEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-work-schedules');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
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
