import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository _repository;

  ForgotPasswordUseCase(this._repository);

  Future<Either<FailureModel, void>> call(String email) =>
      _repository.forgotPassword(email);
}
