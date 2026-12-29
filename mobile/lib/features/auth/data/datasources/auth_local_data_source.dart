import 'package:flutterbase/core/services/credential_service.dart';

class AuthLocalDataSource {
  final CredentialService _credentialService;

  AuthLocalDataSource(this._credentialService);

  Future<void> saveSession({String? accessToken, String? refreshToken}) =>
      _credentialService.saveTokens(
          accessToken: accessToken, refreshToken: refreshToken);

  Future<String?> getToken() => _credentialService.getAccessToken();

  Future<void> clearSession() => _credentialService.clear();
}
