import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_holiday_create_service.dart';
import '../../models/holiday.dart';

class AdminHolidayCreateController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final holiday = Rxn<Holiday>();
  final adminHolidayCreateService = AdminHolidayCreateService();
  final createFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final dateController = TextEditingController();

  Future<void> create() async {
    final params = {
      'name': nameController.text,
      'date': dateController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminHolidayCreateService.create(authController.userId, params);

      holiday.value = Holiday.fromJson(result);
      nameController.clear();
      dateController.clear();
      Get.offAllNamed('/admin/holidays');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    dateController.dispose();
    super.onClose();
  }
}
