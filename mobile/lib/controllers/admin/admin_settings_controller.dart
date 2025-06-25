import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/admin_settings_service.dart';
import '../../models/setting.dart';

class AdminSettingsController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final settings = <Setting>[].obs;
  final adminSettingsService = AdminSettingsService();
  final storeFormKey = GlobalKey<FormState>();
  final siteNameController = TextEditingController();
  final siteDescriptionController = TextEditingController();
  final siteLogoController = TextEditingController();
  final siteFaviconController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactPhoneController = TextEditingController();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = await adminSettingsService.index(authController.userId);

      settings.value =
          (result as List).map((e) => Setting.fromJson(e)).toList();
      siteNameController.clear();
      siteDescriptionController.clear();
      siteLogoController.clear();
      siteFaviconController.clear();
      contactEmailController.clear();
      contactPhoneController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> store() async {
    final params = {
      'site_name': siteNameController.text,
      'site_description': siteDescriptionController.text,
      'site_logo': siteLogoController.text,
      'site_favicon': siteFaviconController.text,
      'contact_email': contactEmailController.text,
      'contact_phone': contactPhoneController.text,
    };

    try {
      isLoading.value = true;
      final result =
          await adminSettingsService.store(authController.userId, params);

      settings.value =
          (result as List).map((e) => Setting.fromJson(e)).toList();
      siteNameController.clear();
      siteDescriptionController.clear();
      siteLogoController.clear();
      siteFaviconController.clear();
      contactEmailController.clear();
      contactPhoneController.clear();
      Get.offAllNamed('/admin/settings');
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
      // await adminSettingsService.delete(id);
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
    siteNameController.dispose();
    siteDescriptionController.dispose();
    siteLogoController.dispose();
    siteFaviconController.dispose();
    contactEmailController.dispose();
    contactPhoneController.dispose();
    super.onClose();
  }
}
