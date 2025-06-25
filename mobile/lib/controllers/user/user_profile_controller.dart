import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../auth_controller.dart';
import '../../services/user_profile_service.dart';
import '../../models/user.dart';

class UserProfileController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final profile = Rxn<User>();
  final userProfileService = UserProfileService();
  final updateProfileFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final imageController = TextEditingController();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = await userProfileService.index();

      profile.value = User.fromJson(result);
      nameController.clear();
      emailController.clear();
      phoneController.clear();
      imageController.clear();
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    final params = {
      'name': nameController.text,
      'email': emailController.text,
      'phone': phoneController.text,
      'image': imageController.text,
    };

    try {
      isLoading.value = true;
      final result = await userProfileService.updateProfile(params);

      profile.value = User.fromJson(result);
      nameController.clear();
      emailController.clear();
      phoneController.clear();
      imageController.clear();
      Get.offAllNamed('/user/profile');
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    imageController.dispose();
    super.onClose();
  }
}
