import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_late_application_service.dart';
import '../../models/late_application.dart';

class UserLateApplicationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myApplications = <LateApplication>[].obs;
  final userLateApplicationService = UserLateApplicationService();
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
      final result = await userLateApplicationService.index(params);

      myApplications.value =
          (result as List).map((e) => LateApplication.fromJson(e)).toList();
      pageController.clear();
      limitController.clear();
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
