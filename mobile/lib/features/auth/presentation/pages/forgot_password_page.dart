import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_fields.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_layout.dart';

class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return AuthLayout(
      formKey: controller.forgotPasswordFormKey,
      title: 'Forgot password?',
      subtitle:
          "Enter your email address and we'll send you instructions to reset your password.",
      children: [
        AuthEmailField(
          controller: controller.emailController,
          onDone: controller.forgotPassword,
        ),
        const SizedBox(height: 24),
        AuthSubmitButton(
          label: 'Send instructions',
          onPressed: controller.forgotPassword,
        ),
      ],
    );
  }
}
