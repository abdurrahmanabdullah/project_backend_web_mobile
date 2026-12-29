import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<Either<FailureModel, User>> login(String email, String password) =>
      guard('LOGIN_ERROR', () async {
        final data = await _remoteDataSource.login(email, password);
        await _localDataSource.saveSession(
          accessToken: data['tokens']['accessToken'],
          refreshToken: data['tokens']['refresh_token'],
        );
        return User.fromJson(data['user']);
      });

  @override
  Future<Either<FailureModel, String>> register(String name, String email,
          String password, String passwordConfirmation) =>
      guard('REGISTER_ERROR', () async {
        final data = await _remoteDataSource.register(
            name, email, password, passwordConfirmation);
        return data['message'] ?? 'Registration successful';
      });

  @override
  Future<Either<FailureModel, void>> forgotPassword(String email) => guard(
      'FORGOT_PASSWORD_ERROR', () => _remoteDataSource.forgotPassword(email));

  @override
  Future<Either<FailureModel, void>> resetPassword(
          String token, String password) =>
      guard('RESET_PASSWORD_ERROR',
          () => _remoteDataSource.resetPassword(token, password));

  @override
  Future<Either<FailureModel, void>> verifyEmail(String token) =>
      guard('VERIFY_EMAIL_ERROR', () => _remoteDataSource.verifyEmail(token));

  @override
  Future<Either<FailureModel, void>> logout() =>
      guard('LOGOUT_ERROR', () => _localDataSource.clearSession());

  @override
  Future<Either<FailureModel, String?>> getToken() =>
      guard('GET_TOKEN_ERROR', () => _localDataSource.getToken());

  @override
  Future<Either<FailureModel, User>> getProfile() => guard('GET_PROFILE_ERROR',
      () async => User.fromJson(await _remoteDataSource.getProfile()));
}
