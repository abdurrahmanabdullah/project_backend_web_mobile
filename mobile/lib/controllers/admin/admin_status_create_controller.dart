import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_status_create_service.dart';
import '../../models/status.dart';

class AdminStatusCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final status = Rxn<Status>();
  final adminStatusCreateService = AdminStatusCreateService();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminStatusCreateService.create(authController.userId, params);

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
