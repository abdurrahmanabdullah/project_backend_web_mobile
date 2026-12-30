import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/department/domain/entities/department.dart';
import 'package:flutterbase/features/designation/domain/entities/designation.dart';
import 'package:flutterbase/features/designation/domain/usecases/create_designation_usecase.dart';
import 'package:flutterbase/features/designation/domain/usecases/get_designation_create_data_usecase.dart';

class AdminDesignationCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final departments = <Department>[].obs;
  final designation = Rxn<Designation>();
  final _getDesignationCreateDataUseCase =
      sl<GetDesignationCreateDataUseCase>();
  final _createDesignationUseCase = sl<CreateDesignationUseCase>();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final departmentIdController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    index(); // The departments to choose from
  }

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result =
          (await _getDesignationCreateDataUseCase(authController.userId))
              .getOrThrow();

      departments.value =
          (result as List).map((e) => Department.fromJson(e)).toList();
      nameController.clear();
      departmentIdController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> create() async {
    final params = {
      'name': nameController.text,
      'department_id': departmentIdController.text,
    };

    try {
      isLoading.value = true;
      final result =
          (await _createDesignationUseCase(authController.userId, params))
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

  @override
  void onClose() {
    nameController.dispose();
    departmentIdController.dispose();
    super.onClose();
  }
}
