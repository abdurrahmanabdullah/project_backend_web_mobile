import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/status/domain/entities/status.dart';
import 'package:flutterbase/features/status/domain/usecases/create_status_usecase.dart';

class AdminStatusCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final status = Rxn<Status>();
  final _createStatusUseCase = sl<CreateStatusUseCase>();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result = (await _createStatusUseCase(authController.userId, params))
          .getOrThrow();

      status.value = Status.fromJson(result);
      nameController.clear();
      Get.offAllNamed('/admin/statuses');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    super.onClose();
  }
}
