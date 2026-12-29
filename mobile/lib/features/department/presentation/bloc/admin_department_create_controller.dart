import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/department/domain/usecases/create_department_usecase.dart';

class AdminDepartmentCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final department = Rxn<Department>();
  final _createDepartmentUseCase = sl<CreateDepartmentUseCase>();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _createDepartmentUseCase(authController.userId, params))
              .getOrThrow();

      department.value = Department.fromJson(result);
      nameController.clear();
      Get.offAllNamed('/admin/departments');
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
