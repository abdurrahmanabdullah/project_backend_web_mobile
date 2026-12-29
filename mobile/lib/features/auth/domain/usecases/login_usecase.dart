import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/user/domain/entities/user.dart';

class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  Future<Either<FailureModel, User>> call(String email, String password) =>
      _repository.login(email, password);
}
