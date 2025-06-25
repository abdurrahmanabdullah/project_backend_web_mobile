import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_status_service.dart';
import '../../models/status.dart';

class AdminStatusController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final statuses = <Status>[].obs;
  final status = Rxn<Status>();
  final adminStatusService = AdminStatusService();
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
      final result =
          await adminStatusService.index(authController.userId, params);

      statuses.value = (result as List).map((e) => Status.fromJson(e)).toList();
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
      final result = await adminStatusService.delete(authController.userId, id);

      status.value = Status.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/statuses');
    } catch (e) {
      Get.snackbar('Error', e.toString());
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
