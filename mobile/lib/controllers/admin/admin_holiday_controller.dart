import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_holiday_service.dart';
import '../../models/holiday.dart';

class AdminHolidayController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final holidays = <Holiday>[].obs;
  final holiday = Rxn<Holiday>();
  final adminHolidayService = AdminHolidayService();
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
          await adminHolidayService.index(authController.userId, params);

      holidays.value =
          (result as List).map((e) => Holiday.fromJson(e)).toList();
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
      final result =
          await adminHolidayService.delete(authController.userId, id);

      holiday.value = Holiday.fromJson(result);
      pageController.clear();
      limitController.clear();
      Get.offAllNamed('/admin/holidays');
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
