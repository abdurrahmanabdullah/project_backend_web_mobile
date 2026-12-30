import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AuthRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> register(String name, String email, String password) {
    return post(ApiEndpoint.authRegister, {
      'name': name,
      'email': email,
      'password': password,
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

  Future<void> resetPassword(
      String token, String email, String password) async {
    await post(ApiEndpoint.authResetPassword, {
      'token': token,
      'email': email,
      'password': password,
    });
  }

  Future<void> verifyEmail(String id, String token) async {
    await post(ApiEndpoint.authVerifyEmail, {'id': id, 'token': token});
  }

  Future<dynamic> getProfile() => get(ApiEndpoint.authProfile);
}
