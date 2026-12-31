import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_fields.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_layout.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_text_field.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return AuthLayout(
      formKey: controller.registerFormKey,
      title: 'Create your account',
      subtitle: 'Enter your details to get started.',
      children: [
        AuthTextField(
          controller: controller.nameController,
          label: 'Full name',
          hint: 'Enter your name',
          icon: Icons.person_outline,
          keyboardType: TextInputType.name,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.name],
          validator: (value) =>
              value?.isEmpty ?? true ? 'Please enter your name' : null,
        ),
        const SizedBox(height: 16),
        AuthEmailField(controller: controller.emailController),
        const SizedBox(height: 16),
        AuthPasswordField(
          controller: controller.passwordController,
          hint: 'Create a password',
          helperText: 'At least 6 characters',
          isNew: true,
          validator: (value) =>
              value?.isEmpty ?? true ? 'Please enter your password' : null,
        ),
        const SizedBox(height: 16),
        AuthPasswordField(
          controller: controller.confirmPasswordController,
          label: 'Confirm password',
          hint: 'Enter it again',
          isNew: true,
          onDone: controller.register,
          validator: (value) {
            if (value?.isEmpty ?? true) return 'Please confirm password';
            return value == controller.passwordController.text
                ? null
                : 'Passwords do not match';
          },
        ),
        const SizedBox(height: 24),
        AuthSubmitButton(label: 'Register', onPressed: controller.register),
      ],
    );
  }
}
