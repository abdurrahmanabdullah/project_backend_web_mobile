import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_late_application_service.dart';
import '../../models/late_application.dart';

class AdminLateApplicationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final lateApplications = <LateApplication>[].obs;
  final adminLateApplicationService = AdminLateApplicationService();
  final indexFormKey = GlobalKey<FormState>();
  final pageController = TextEditingController();
  final limitController = TextEditingController();

  Future<void> index() async {
    final params = {
      'page': pageController.text,
      'limit': limitController.text,
    };

    try {
      isLoading.value = true;
      final result = await adminLateApplicationService.index(
          authController.userId, params);

      lateApplications.value =
          (result as List).map((e) => LateApplication.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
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
      // await adminLateApplicationService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      await index(); // Refresh the list
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    limitController.dispose();
    super.onClose();
  }
}
