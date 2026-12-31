import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';
import 'package:flutterbase/features/auth/presentation/widgets/auth_layout.dart';
import 'package:flutterbase/features/laundry/presentation/widgets/laundry_theme.dart';

class VerifyEmailPage extends StatefulWidget {
  final String id;
  final String token;

  const VerifyEmailPage({super.key, required this.id, required this.token});

  @override
  State<VerifyEmailPage> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailPage> {
  bool _isLoading = true;
  String _message = 'Verifying your email...';
  bool _isError = false;

  @override
  void initState() {
    super.initState();
    _verifyEmail();
  }

  Future<void> _verifyEmail() async {
    try {
      final verifyEmailUseCase = sl<VerifyEmailUseCase>();
      (await verifyEmailUseCase(widget.id, widget.token)).getOrThrow();
      setState(() {
        _isLoading = false;
        _message = 'Email verified successfully!';
      });
      Future.delayed(const Duration(seconds: 3), () {
        Get.offAllNamed('/login');
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _isError = true;
        _message = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = LaundryColors.of(context);
    return AuthLayout(
      title: 'Email verification',
      subtitle: _message,
      children: [
        if (_isLoading)
          const Center(child: CircularProgressIndicator())
        else
          Icon(
            _isError ? Icons.error_outline : Icons.check_circle_outline,
            size: 64,
            color: _isError ? colors.red : colors.green,
          ),
        if (_isError) ...[
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Get.offAllNamed('/login'),
            child: const Text('Back to login'),
          ),
        ],
      ],
    );
  }
}
