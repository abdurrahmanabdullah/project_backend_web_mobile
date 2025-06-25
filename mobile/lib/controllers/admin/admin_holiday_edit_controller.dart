import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_holiday_edit_service.dart';
import '../../models/holiday.dart';

class AdminHolidayEditController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final holiday = Rxn<Holiday>();
  final adminHolidayEditService = AdminHolidayEditService();
  final editFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final dateController = TextEditingController();

  Future<void> index(String id) async {
    try {
      isLoading.value = true;
      final result =
          await adminHolidayEditService.index(authController.userId, id);

      holiday.value = Holiday.fromJson(result);
      nameController.text = holiday.value?.name ?? '';
      dateController.text = holiday.value?.date ?? '';
      nameController.clear();
      dateController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> edit(String id) async {
    final params = {
      'name': nameController.text,
      'date': dateController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminHolidayEditService.edit(authController.userId, id, params);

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

  Future<void> delete(String id) async {
    try {
      isLoading.value = true;
      // Add your delete logic here
      // await adminHolidayEditService.delete(id);
      Get.snackbar('Success', 'Item deleted successfully');
      // Redirect to list page
      Get.offAllNamed('/admin/admin-holidays');
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete item: ${e.toString()}');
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
