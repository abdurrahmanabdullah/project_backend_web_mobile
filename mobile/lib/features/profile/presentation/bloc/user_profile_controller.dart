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

  /// Fills the form, and the name shown in the menu.
  void _show(User user) {
    profile.value = user;
    authController.user.value = user;
    nameController.text = user.name;
    emailController.text = user.email;
    phoneController.text = user.phone;
    imageController.text = user.image ?? '';
  }

  Future<void> index() async {
    try {
      isLoading.value = true;
      final result = (await _getUserProfileUseCase()).getOrThrow();

      _show(User.fromJson(result));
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

      _show(User.fromJson(result));
      Get.snackbar('Success', 'Profile updated');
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
