import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';

class GetTokenUseCase {
  final AuthRepository _repository;

  GetTokenUseCase(this._repository);

  Future<Either<FailureModel, String?>> call() => _repository.getToken();
}
