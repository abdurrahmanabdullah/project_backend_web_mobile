import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_designation_create_service.dart';
import '../../models/department.dart';
import '../../models/designation.dart';

class AdminDesignationCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final departments = <Department>[].obs;
  final designation = Rxn<Designation>();
  final adminDesignationCreateService = AdminDesignationCreateService();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final departmentIdController = TextEditingController();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result =
          await adminDesignationCreateService.index(authController.userId);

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
      final result = await adminDesignationCreateService.create(
          authController.userId, params);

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
