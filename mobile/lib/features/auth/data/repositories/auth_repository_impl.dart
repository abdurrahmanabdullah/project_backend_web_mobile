import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/auth/domain/entities/user.dart';
import 'package:flutterbase/flavor/app_config.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource);

  static const _demoToken = 'demo:';

  static User _demoUser(String email) => User.fromJson({
        'id': 'demo',
        'name': email.split('@').first,
        'email': email,
        'role': 'user',
      });

  @override
  Future<Either<FailureModel, User>> login(String email, String password) =>
      guard('LOGIN_ERROR', () async {
        if (AppConfig.demoLogin) {
          await _localDataSource.saveSession(accessToken: '$_demoToken$email');
          return _demoUser(email);
        }
        final data = await _remoteDataSource.login(email, password);
        await _localDataSource.saveSession(
          accessToken: data['tokens']['accessToken'],
          refreshToken: data['tokens']['refresh_token'],
        );
        return User.fromJson(data['user']);
      });

  @override
  Future<Either<FailureModel, String>> register(
          String name, String email, String password) =>
      guard('REGISTER_ERROR', () async {
        final data = await _remoteDataSource.register(name, email, password);
        return data['message'] ?? 'Registration successful';
      });

  @override
  Future<Either<FailureModel, void>> forgotPassword(String email) => guard(
      'FORGOT_PASSWORD_ERROR', () => _remoteDataSource.forgotPassword(email));

  @override
  Future<Either<FailureModel, void>> resetPassword(
          String token, String email, String password) =>
      guard('RESET_PASSWORD_ERROR',
          () => _remoteDataSource.resetPassword(token, email, password));

  @override
  Future<Either<FailureModel, void>> verifyEmail(String id, String token) =>
      guard(
          'VERIFY_EMAIL_ERROR', () => _remoteDataSource.verifyEmail(id, token));

  @override
  Future<Either<FailureModel, void>> logout() =>
      guard('LOGOUT_ERROR', () => _localDataSource.clearSession());

  @override
  Future<Either<FailureModel, String?>> getToken() =>
      guard('GET_TOKEN_ERROR', () => _localDataSource.getToken());

  @override
  Future<Either<FailureModel, User>> getProfile() =>
      guard('GET_PROFILE_ERROR', () async {
        final token = await _localDataSource.getToken() ?? '';
        if (token.startsWith(_demoToken)) {
          if (AppConfig.demoLogin) {
            return _demoUser(token.substring(_demoToken.length));
          }
          throw 'Please log in again';
        }
        return User.fromJson(await _remoteDataSource.getProfile());
      });
}
