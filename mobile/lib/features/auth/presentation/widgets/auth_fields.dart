import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_text_field.dart';

class AuthEmailField extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback? onDone;

  const AuthEmailField({super.key, required this.controller, this.onDone});

  @override
  Widget build(BuildContext context) => AuthTextField(
        controller: controller,
        label: 'Email',
        hint: 'name@example.com',
        icon: Icons.mail_outline,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        onDone: onDone,
        validator: (value) =>
            value?.isEmpty ?? true ? 'Please enter your email' : null,
      );
}

/// Password box with a button that shows or hides the text.
class AuthPasswordField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String? helperText;
  final bool isNew;
  final FormFieldValidator<String> validator;
  final VoidCallback? onDone;

  const AuthPasswordField({
    super.key,
    required this.controller,
    required this.validator,
    this.label = 'Password',
    this.hint = 'Enter your password',
    this.helperText,
    this.isNew = false,
    this.onDone,
  });

  @override
  State<AuthPasswordField> createState() => _AuthPasswordFieldState();
}

class _AuthPasswordFieldState extends State<AuthPasswordField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) => AuthTextField(
        controller: widget.controller,
        label: widget.label,
        hint: widget.hint,
        helperText: widget.helperText,
        icon: Icons.lock_outline,
        suffixIcon: IconButton(
          tooltip: _hidden ? 'Show password' : 'Hide password',
          icon: Icon(
            _hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            size: 20,
          ),
          onPressed: () => setState(() => _hidden = !_hidden),
        ),
        obscureText: _hidden,
        autofillHints: [
          widget.isNew ? AutofillHints.newPassword : AutofillHints.password,
        ],
        onDone: widget.onDone,
        validator: widget.validator,
      );
}

/// Main button of the form, with a spinner while the server answers.
class AuthSubmitButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;

  const AuthSubmitButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();
    return Obx(() {
      final loading = controller.isLoading.value;
      return ElevatedButton(
        style: ElevatedButton.styleFrom(minimumSize: const Size(64, 52)),
        onPressed: loading ? null : onPressed,
        child: loading
            ? const SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            : Text(label),
      );
    });
  }
}
