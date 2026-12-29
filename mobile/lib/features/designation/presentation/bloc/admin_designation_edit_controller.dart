import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/designation/domain/entities/designation.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/update_designation_usecase.dart';

class AdminDesignationEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final designation = Rxn<Designation>();
  final departments = <Department>[].obs;
  final _getDesignationUseCase = sl<GetDesignationUseCase>();
  final _updateDesignationUseCase = sl<UpdateDesignationUseCase>();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final departmentIdController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result = (await _getDesignationUseCase(authController.userId, id))
          .getOrThrow();

      designation.value = Designation.fromJson(result['designation']);

      nameController.text = designation.value?.name ?? '';
      departmentIdController.text = designation.value?.departmentId ?? '';
      departments.value = (result['departments'] as List)
          .map((e) => Department.fromJson(e))
          .toList();

      nameController.text = designation.value?.name ?? '';
      departmentIdController.text = designation.value?.departmentId ?? '';
      nameController.clear();
      departmentIdController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> edit(String id) async {
    final params = {
      'name': nameController.text,
      'department_id': departmentIdController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _updateDesignationUseCase(authController.userId, id, params))
              .getOrThrow();

      designation.value = Designation.fromJson(result);
      nameController.clear();
      departmentIdController.clear();
      Get.offAllNamed('/admin/designations');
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
      // await adminDesignationEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-designations');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    departmentIdController.dispose();
    super.onClose();
  }
}
