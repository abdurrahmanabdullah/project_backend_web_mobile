import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/work_schedule/domain/entities/work_schedule.dart';
import 'package:flutterbase/features/work_schedule/domain/usecases/create_work_schedule_usecase.dart';

class AdminWorkScheduleCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final workSchedule = Rxn<WorkSchedule>();
  final _createWorkScheduleUseCase = sl<CreateWorkScheduleUseCase>();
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
      final result =
          (await _createWorkScheduleUseCase(authController.userId, params))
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

  @override
  void onClose() {
    nameController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    breakDurationMinutesController.dispose();
    super.onClose();
  }
}
