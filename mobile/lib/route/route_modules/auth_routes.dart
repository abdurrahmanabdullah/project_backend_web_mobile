import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/pages/forgot_password_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/login_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/register_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/reset_password_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/splash_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/verify_email_page.dart';

final List<GetPage> authRoutes = [
  GetPage(name: '/splash', page: () => const SplashPage()),
  GetPage(
    name: '/login',
    page: () => const LoginPage(),
    transition: Transition.fadeIn,
  ),
  GetPage(name: '/register', page: () => const RegisterPage()),
  GetPage(name: '/forgot-password', page: () => const ForgotPasswordPage()),
  GetPage(
    name: '/reset-password/:token',
    page: () => ResetPasswordPage(
      token: Get.parameters['token'] ?? '',
      email: Get.parameters['email'] ?? '',
    ),
  ),
  GetPage(
    name: '/verify-email/:token',
    page: () => VerifyEmailPage(
      id: Get.parameters['id'] ?? '',
      token: Get.parameters['token'] ?? '',
    ),
  ),
];
