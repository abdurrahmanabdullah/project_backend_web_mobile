import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/late_application/domain/usecases/apply_late_usecase.dart';

class UserApplyLateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final application = Rxn<LateApplication>();
  final _applyLateUseCase = sl<ApplyLateUseCase>();
  final createFormKey = GlobalKey<FormState>();
  final dateController = TextEditingController();
  final reasonController = TextEditingController();

  Future<void> create() async {
    final params = {
      'date': dateController.text,
      'reason': reasonController.text,
    };

    try {
      isLoading.value = true;
      final result = (await _applyLateUseCase(params)).getOrThrow();

      application.value = LateApplication.fromJson(result);
      dateController.clear();
      reasonController.clear();
      Get.offAllNamed('/user/late-applications');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    dateController.dispose();
    reasonController.dispose();
    super.onClose();
  }
}
