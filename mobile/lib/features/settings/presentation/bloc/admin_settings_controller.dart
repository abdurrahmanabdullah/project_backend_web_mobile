import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/settings/domain/entities/setting.dart';
import 'package:flutterbase/features/settings/domain/usecases/get_settings_usecase.dart';
import 'package:flutterbase/features/settings/domain/usecases/save_settings_usecase.dart';

class AdminSettingsController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final settings = <Setting>[].obs;
  final _getSettingsUseCase = sl<GetSettingsUseCase>();
  final _saveSettingsUseCase = sl<SaveSettingsUseCase>();
  final storeFormKey = GlobalKey<FormState>();
  final siteNameController = TextEditingController();
  final siteDescriptionController = TextEditingController();
  final siteLogoController = TextEditingController();
  final siteFaviconController = TextEditingController();
  final contactEmailController = TextEditingController();
  final contactPhoneController = TextEditingController();

  /// The API keeps one row of settings. Fills the form with it.
  void _show(Setting setting) {
    settings.value = [setting];
    siteNameController.text = setting.siteName;
    siteDescriptionController.text = setting.siteDescription ?? '';
    siteLogoController.text = setting.siteLogo ?? '';
    siteFaviconController.text = setting.siteFavicon ?? '';
    contactEmailController.text = setting.contactEmail ?? '';
    contactPhoneController.text = setting.contactPhone ?? '';
  }

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result =
          (await _getSettingsUseCase(authController.userId)).getOrThrow();

      _show(Setting.fromJson(result));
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
      final result = (await _saveSettingsUseCase(authController.userId, params))
          .getOrThrow();

      _show(Setting.fromJson(result));
      Get.snackbar('Success', 'Settings saved');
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
