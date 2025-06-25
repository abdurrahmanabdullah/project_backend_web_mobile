import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_department_create_service.dart';
import '../../models/department.dart';

class AdminDepartmentCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final department = Rxn<Department>();
  final adminDepartmentCreateService = AdminDepartmentCreateService();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result = await adminDepartmentCreateService.create(
          authController.userId, params);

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
