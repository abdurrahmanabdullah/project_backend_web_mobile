import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/profile/domain/repositories/profile_repository.dart';

class GetUserProfileUseCase {
  final ProfileRepository _repository;

  GetUserProfileUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call() => _repository.getUserProfile();
}
