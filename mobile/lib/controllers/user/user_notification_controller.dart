import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_notification_service.dart';
import '../../models/app_notification.dart';

class UserNotificationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final notifications = <AppNotification>[].obs;
  final userNotificationService = UserNotificationService();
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
      final result = await userNotificationService.index(params);

      notifications.value =
          (result as List).map((e) => AppNotification.fromJson(e)).toList();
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
