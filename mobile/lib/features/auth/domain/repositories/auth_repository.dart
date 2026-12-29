import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

abstract interface class AuthRepository {
  Future<Either<FailureModel, User>> login(String email, String password);

  Future<Either<FailureModel, String>> register(
      String name, String email, String password, String passwordConfirmation);

  Future<Either<FailureModel, void>> forgotPassword(String email);

  Future<Either<FailureModel, void>> resetPassword(
      String token, String password);

  Future<Either<FailureModel, void>> verifyEmail(String token);

  Future<Either<FailureModel, void>> logout();

  Future<Either<FailureModel, String?>> getToken();

  Future<Either<FailureModel, User>> getProfile();
}
