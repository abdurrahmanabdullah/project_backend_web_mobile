import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/auth/domain/entities/user.dart';

class GetProfileUseCase {
  final AuthRepository _repository;

  GetProfileUseCase(this._repository);

  Future<Either<FailureModel, User>> call() => _repository.getProfile();
}
