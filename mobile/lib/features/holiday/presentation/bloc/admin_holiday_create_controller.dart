import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/holiday/domain/entities/holiday.dart';
import 'package:flutterbase/features/holiday/domain/usecases/create_holiday_usecase.dart';

class AdminHolidayCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final holiday = Rxn<Holiday>();
  final _createHolidayUseCase = sl<CreateHolidayUseCase>();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final dateController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
      'date': dateController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _createHolidayUseCase(authController.userId, params))
              .getOrThrow();

      holiday.value = Holiday.fromJson(result);
      nameController.clear();
      dateController.clear();
      Get.offAllNamed('/admin/holidays');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    dateController.dispose();
    super.onClose();
  }
}
