import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/profile/domain/usecases/get_user_profile_usecase.dart';
import 'package:flutterbase/features/profile/domain/usecases/update_user_profile_usecase.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class UserProfileController extends GetxController {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();

  final profile = Rxn<User>();
  final _getUserProfileUseCase = sl<GetUserProfileUseCase>();
  final _updateUserProfileUseCase = sl<UpdateUserProfileUseCase>();
  final updateProfileFormKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final imageController = TextEditingController();

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = (await _getUserProfileUseCase()).getOrThrow();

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
      final result = (await _updateUserProfileUseCase(params)).getOrThrow();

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
