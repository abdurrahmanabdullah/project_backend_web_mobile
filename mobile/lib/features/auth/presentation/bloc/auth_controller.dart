import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_token_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class AuthController extends GetxController {
  final _getTokenUseCase = sl<GetTokenUseCase>();
  final _getProfileUseCase = sl<GetProfileUseCase>();
  final _loginUseCase = sl<LoginUseCase>();
  final _logoutUseCase = sl<LogoutUseCase>();
  final _registerUseCase = sl<RegisterUseCase>();
  final _forgotPasswordUseCase = sl<ForgotPasswordUseCase>();
  final _resetPasswordUseCase = sl<ResetPasswordUseCase>();
  final isLoading = false.obs;
  final isAuthenticated = false.obs;
  final userRole = ''.obs;
  final user = Rxn<User>();

  // Form keys
  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final forgotPasswordFormKey = GlobalKey<FormState>();
  final resetPasswordFormKey = GlobalKey<FormState>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
    checkAuthStatus(); // Needs the app on screen, because it opens a page
  }

  String get userId => user.value?.id ?? '';

  Future<void> checkAuthStatus() async {
    final token = (await _getTokenUseCase()).getOrThrow();
    if (token != null) {
      try {
        final userData = (await _getProfileUseCase()).getOrThrow();
        user.value = userData;
        userRole.value = userData.role;
        isAuthenticated.value = true;
        _redirectBasedOnRole();
      } catch (e) {
        await logout();
      }
    }
  }

  Future<void> login() async {
    if (loginFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        final userData = (await _loginUseCase(
          emailController.text,
          passwordController.text,
        ))
            .getOrThrow();
        user.value = userData;
        userRole.value = userData.role;
        isAuthenticated.value = true;
        passwordController.clear();
        _redirectBasedOnRole();
        Get.snackbar('Success', 'Login successful');
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  void _redirectBasedOnRole() {
    if (userRole.value == 'admin') {
      Get.offAllNamed('/admin/dashboard');
    } else if (userRole.value == 'user') {
      Get.offAllNamed('/user/dashboard');
    } else {
      Get.offAllNamed('/home');
    }
  }

  Future<void> logout() async {
    (await _logoutUseCase()).getOrThrow();
    isAuthenticated.value = false;
    userRole.value = '';
    user.value = null;
    // Opening it twice would show two forms with the same key
    if (Get.currentRoute != '/login') Get.offAllNamed('/login');
  }

  /// Back to the login page. Get.back() only closes a message, if one is open.
  void _closePage() => Get.key.currentState?.pop();

  Future<void> register() async {
    if (registerFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        final message = (await _registerUseCase(
          nameController.text,
          emailController.text,
          passwordController.text,
        ))
            .getOrThrow();
        nameController.clear();
        passwordController.clear();
        confirmPasswordController.clear();
        _closePage();
        Get.snackbar('Success', message);
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> forgotPassword() async {
    if (forgotPasswordFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        (await _forgotPasswordUseCase(emailController.text)).getOrThrow();
        _closePage();
        Get.snackbar(
          'Success',
          'Password reset instructions have been sent to your email',
          duration: const Duration(seconds: 5),
        );
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Add reset password method
  Future<void> resetPassword(String token, String email) async {
    if (resetPasswordFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        (await _resetPasswordUseCase(token, email, passwordController.text))
            .getOrThrow();
        Get.offAllNamed('/login');
        Get.snackbar(
          'Success',
          'Password has been reset successfully',
          duration: const Duration(seconds: 5),
        );
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
