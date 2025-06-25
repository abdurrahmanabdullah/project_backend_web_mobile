import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_apply_late_service.dart';
import '../../models/late_application.dart';

class UserApplyLateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final application = Rxn<LateApplication>();
  final userApplyLateService = UserApplyLateService();
  final createFormKey = GlobalKey<FormState>();
  final dateController = TextEditingController();
  final reasonController = TextEditingController();

  Future<void> create() async {
    final params = {
      'date': dateController.text,
      'reason': reasonController.text,
    };

    try {
      isLoading.value = true;
      final result = await userApplyLateService.create(params);

      application.value = LateApplication.fromJson(result);
      dateController.clear();
      reasonController.clear();
      Get.offAllNamed('/user/late-applications');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    dateController.dispose();
    reasonController.dispose();
    super.onClose();
  }
}
