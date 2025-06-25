import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_department_edit_service.dart';
import '../../models/department.dart';

class AdminDepartmentEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final department = Rxn<Department>();
  final adminDepartmentEditService = AdminDepartmentEditService();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminDepartmentEditService.index(authController.userId, id);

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
      final result = await adminDepartmentEditService.edit(
          authController.userId, id, params);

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
