/// Every API path used by the app.
abstract final class ApiEndpoint {
  static const String authForgotPassword = '/auth/forgot-password';
  static const String authLogin = '/auth/login';
  static const String authProfile = '/auth/profile';
  static const String authRegister = '/auth/register';
  static const String authResetPassword = '/auth/reset-password';
  static const String authVerifyEmail = '/auth/verify-email';
}
