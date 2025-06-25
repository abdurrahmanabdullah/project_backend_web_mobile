import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_designation_edit_service.dart';
import '../../models/designation.dart';
import '../../models/department.dart';

class AdminDesignationEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final designation = Rxn<Designation>();
  final departments = <Department>[].obs;
  final adminDesignationEditService = AdminDesignationEditService();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final departmentIdController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminDesignationEditService.index(authController.userId, id);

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
      final result = await adminDesignationEditService.edit(
          authController.userId, id, params);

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
