import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';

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
    return Scaffold(
      body: Center(
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: SizedBox(
              width: 350,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (_isLoading)
                      const CircularProgressIndicator()
                    else
                      Icon(
                        _isError ? Icons.error : Icons.check_circle,
                        size: 64,
                        color: _isError ? Colors.red : Colors.green,
                      ),
                    const SizedBox(height: 16),
                    Text(
                      _message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: _isError ? Colors.red : null,
                      ),
                    ),
                    if (_isError)
                      TextButton(
                        onPressed: () => Get.offAllNamed('/login'),
                        child: const Text('Return to Login'),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
