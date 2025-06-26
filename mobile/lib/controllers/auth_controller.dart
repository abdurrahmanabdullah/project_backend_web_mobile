import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/user.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final authService = AuthService();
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
    // emailController = TextEditingController(text: 'admin@example.com');
    // TextEditingController(text: 'johndoe@example.com');
    emailController = TextEditingController(text: 'admin1@appatonce.com');
    // ✅ Autofill
    passwordController = TextEditingController(text: '12345678'); // ✅ Autofill
    confirmPasswordController = TextEditingController();
    checkAuthStatus();
  }
  // @override
  // void onInit() {
  //   super.onInit();
  //   nameController = TextEditingController();
  //   emailController = TextEditingController();
  //   passwordController = TextEditingController();
  //   confirmPasswordController = TextEditingController();
  //   checkAuthStatus();
  // }

  String get userId => user.value?.id ?? '';

  Future<void> checkAuthStatus() async {
    final token = await authService.getToken();
    if (token != null) {
      try {
        final userData = await authService.getProfile();
        user.value = userData;
        userRole.value = userData.role;
        isAuthenticated.value = true;
      } catch (e) {
        await logout();
      }
    }
  }

  Future<void> login() async {
    if (loginFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        final userData = await authService.login(
          emailController.text,
          passwordController.text,
        );
        user.value = userData;
        userRole.value = userData.role;
        isAuthenticated.value = true;
        Get.snackbar('Success', 'Login successful');
        _redirectBasedOnRole();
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
    await authService.logout();
    isAuthenticated.value = false;
    userRole.value = '';
    user.value = null;
    Get.offAllNamed('/login');
  }

  Future<void> register() async {
    if (registerFormKey.currentState?.validate() ?? false) {
      //try {
      isLoading.value = true;
      final message = await authService.register(
        nameController.text,
        emailController.text,
        passwordController.text,
        confirmPasswordController.text,
      );
      print(message);
      Get.snackbar('Error', message.toString());
      Get.back();
      // } catch (e) {
      //   Get.snackbar('Error', e.toString());
      // } finally {
      //   isLoading.value = false;
      // }
    }
  }

  Future<void> forgotPassword() async {
    if (forgotPasswordFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        await authService.forgotPassword(emailController.text);
        Get.snackbar(
          'Success',
          'Password reset instructions have been sent to your email',
          duration: const Duration(seconds: 5),
        );
        Get.back();
      } catch (e) {
        Get.snackbar('Error', e.toString());
      } finally {
        isLoading.value = false;
      }
    }
  }

  // Add reset password method
  Future<void> resetPassword(String token) async {
    if (resetPasswordFormKey.currentState?.validate() ?? false) {
      try {
        isLoading.value = true;
        await authService.resetPassword(token, passwordController.text);
        Get.snackbar(
          'Success',
          'Password has been reset successfully',
          duration: const Duration(seconds: 5),
        );
        Get.offAllNamed('/login');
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
