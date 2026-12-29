import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/notifications/domain/entities/app_notification.dart';
import 'package:flutterbase/features/notifications/domain/usecases/get_my_notifications_usecase.dart';

class UserNotificationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final notifications = <AppNotification>[].obs;
  final _getMyNotificationsUseCase = sl<GetMyNotificationsUseCase>();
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
      final result = (await _getMyNotificationsUseCase(params)).getOrThrow();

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
