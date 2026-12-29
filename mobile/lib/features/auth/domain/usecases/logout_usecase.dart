import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';

class LogoutUseCase {
  final AuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<Either<FailureModel, void>> call() => _repository.logout();
}
