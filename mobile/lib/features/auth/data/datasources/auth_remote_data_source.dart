import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AuthRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> register(
      String name, String email, String password, String passwordConfirmation) {
    return post(ApiEndpoint.authRegister, {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });
  }

  Future<dynamic> login(String email, String password) {
    return post(ApiEndpoint.authLogin, {
      'email': email,
      'password': password,
    });
  }

  Future<void> forgotPassword(String email) async {
    await post(ApiEndpoint.authForgotPassword, {'email': email});
  }

  Future<void> resetPassword(String token, String password) async {
    await post(ApiEndpoint.authResetPassword, {
      'token': token,
      'password': password,
    });
  }

  Future<void> verifyEmail(String token) async {
    await get('${ApiEndpoint.authVerifyEmail}/$token');
  }

  Future<dynamic> getProfile() => get(ApiEndpoint.authProfile);
}
