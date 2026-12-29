import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/department/domain/usecases/get_department_usecase.dart';
import 'package:flutterbase/features/department/domain/usecases/update_department_usecase.dart';

class AdminDepartmentEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final department = Rxn<Department>();
  final _getDepartmentUseCase = sl<GetDepartmentUseCase>();
  final _updateDepartmentUseCase = sl<UpdateDepartmentUseCase>();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          (await _getDepartmentUseCase(authController.userId, id)).getOrThrow();

      department.value = Department.fromJson(result);
      nameController.text = department.value?.name ?? '';
      nameController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> edit(String id) async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _updateDepartmentUseCase(authController.userId, id, params))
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

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      // Add your delete logic here
      // await adminDepartmentEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-departments');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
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
