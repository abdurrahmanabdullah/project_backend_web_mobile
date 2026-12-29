import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/late_application/domain/entities/late_application.dart';
import 'package:flutterbase/features/late_application/domain/usecases/get_my_late_applications_usecase.dart';

class UserLateApplicationController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final myApplications = <LateApplication>[].obs;
  final _getMyLateApplicationsUseCase = sl<GetMyLateApplicationsUseCase>();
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
      final result = (await _getMyLateApplicationsUseCase(params)).getOrThrow();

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
