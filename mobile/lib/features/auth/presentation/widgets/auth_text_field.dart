import 'package:flutter/material.dart';

import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

/// Text box with its name above it, so the name stays visible while typing.
class AuthTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final String? helperText;
  final IconData icon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHints;
  final FormFieldValidator<String> validator;

  /// Called by the keyboard's done key. Without it, the key opens the next box.
  final VoidCallback? onDone;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.validator,
    this.helperText,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onDone,
  });

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Screen readers get the name from the box itself
        ExcludeSemantics(
          child: Text(
            label,
            style: TextStyle(color: colors.text, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 8),
        Semantics(
          label: label,
          child: TextFormField(
            controller: controller,
            decoration: InputDecoration(
              hintText: hint,
              helperText: helperText,
              fillColor: colors.background,
              prefixIcon: Icon(icon, size: 20),
              suffixIcon: suffixIcon,
            ),
            obscureText: obscureText,
            keyboardType: keyboardType,
            textCapitalization: textCapitalization,
            textInputAction:
                onDone == null ? TextInputAction.next : TextInputAction.done,
            onFieldSubmitted: (_) => onDone?.call(),
            autocorrect: false,
            autofillHints: autofillHints,
            validator: validator,
          ),
        ),
      ],
    );
  }
}
