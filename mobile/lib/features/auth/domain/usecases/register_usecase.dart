import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  final AuthRepository _repository;

  RegisterUseCase(this._repository);

  Future<Either<FailureModel, String>> call(String name, String email,
          String password, String passwordConfirmation) =>
      _repository.register(name, email, password, passwordConfirmation);
}
