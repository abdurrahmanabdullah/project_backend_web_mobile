import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_status_edit_service.dart';
import '../../models/status.dart';

class AdminStatusEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final status = Rxn<Status>();
  final adminStatusEditService = AdminStatusEditService();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminStatusEditService.index(authController.userId, id);

      status.value = Status.fromJson(result);
      nameController.text = status.value?.name ?? '';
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
          await adminStatusEditService.edit(authController.userId, id, params);

      status.value = Status.fromJson(result);
      nameController.clear();
      Get.offAllNamed('/admin/statuses');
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
      // await adminStatusEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-statuses');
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
