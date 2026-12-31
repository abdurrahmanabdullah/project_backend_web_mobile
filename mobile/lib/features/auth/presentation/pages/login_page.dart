import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/register_page.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_fields.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_layout.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return AuthLayout(
      formKey: controller.loginFormKey,
      title: 'Welcome back',
      subtitle: 'Log in to manage orders, clothes and deliveries.',
      footer: OutlinedButton.icon(
        onPressed: () => Get.toNamed('/track-order'),
        icon: const Icon(Icons.local_laundry_service_outlined),
        label: const Text('Track your laundry order'),
      ),
      children: [
        AuthEmailField(controller: controller.emailController),
        const SizedBox(height: 16),
        AuthPasswordField(
          controller: controller.passwordController,
          onDone: controller.login,
          validator: (value) =>
              value?.isEmpty ?? true ? 'Please enter your password' : null,
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () => Get.to(() => const ForgotPasswordPage()),
            child: const Text('Forgot password?'),
          ),
        ),
        const SizedBox(height: 8),
        AuthSubmitButton(label: 'Log in', onPressed: controller.login),
        const SizedBox(height: 12),
        // Wraps to a second line on small screens
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text("Don't have an account?"),
            TextButton(
              onPressed: () => Get.to(() => const RegisterPage()),
              child: const Text('Register'),
            ),
          ],
        ),
      ],
    );
  }
}
