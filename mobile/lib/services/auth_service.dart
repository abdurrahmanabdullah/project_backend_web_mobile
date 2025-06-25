import '../models/user.dart';
import './base_service.dart';

class AuthService extends BaseService {
  Future<String> register(String name, String email, String password,
      String passwordConfirmation) async {
    final data = await post('auth/register', {
      'name': name,
      'email': email,
      'password': password,
      'password_confirmation': passwordConfirmation,
    });
    return data['message'] ?? 'Registration successful';
  }

  Future<User> login(String email, String password) async {
    final data = await post('auth/login', {
      'email': email,
      'password': password,
    });
    await storage.write(
        key: 'access_token', value: data['tokens']['accessToken']);
    await storage.write(
        key: 'refresh_token', value: data['tokens']['refresh_token']);
    return User.fromJson(data['user']);
  }

  Future<void> forgotPassword(String email) async {
    await post('auth/forgot-password', {'email': email});
  }

  Future<void> resetPassword(String token, String password) async {
    await post('auth/reset-password', {
      'token': token,
      'password': password,
    });
  }

  Future<void> verifyEmail(String token) async {
    await get('auth/verify-email/$token');
  }

  Future<void> logout() async {
    await storage.deleteAll();
  }

  Future<String?> getToken() async {
    return await storage.read(key: 'access_token');
  }

  Future<User> getProfile() async {
    final data = await get('auth/profile');
    return User.fromJson(data);
  }
}
