import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_fields.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_layout.dart';

class ResetPasswordPage extends StatelessWidget {
  final String token;
  final String email;

  const ResetPasswordPage(
      {super.key, required this.token, required this.email});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    void submit() => controller.resetPassword(token, email);

    return AuthLayout(
      formKey: controller.resetPasswordFormKey,
      title: 'Set a new password',
      subtitle: 'Type it twice, so there are no typing mistakes.',
      children: [
        AuthPasswordField(
          controller: controller.passwordController,
          label: 'New password',
          hint: 'Create a password',
          isNew: true,
          validator: (value) =>
              value?.isEmpty ?? true ? 'Please enter new password' : null,
        ),
        const SizedBox(height: 16),
        AuthPasswordField(
          controller: controller.confirmPasswordController,
          label: 'Confirm password',
          hint: 'Enter it again',
          isNew: true,
          onDone: submit,
          validator: (value) {
            if (value?.isEmpty ?? true) return 'Please confirm password';
            return value == controller.passwordController.text
                ? null
                : 'Passwords do not match';
          },
        ),
        const SizedBox(height: 24),
        AuthSubmitButton(label: 'Reset password', onPressed: submit),
      ],
    );
  }
}
