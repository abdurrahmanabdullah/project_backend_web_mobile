import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/profile/domain/repositories/profile_repository.dart';

class UpdateUserProfileUseCase {
  final ProfileRepository _repository;

  UpdateUserProfileUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(Map<String, dynamic> params) =>
      _repository.updateUserProfile(params);
}
