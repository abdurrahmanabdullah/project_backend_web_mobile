import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/user/domain/repositories/user_repository.dart';

class GetUsersUseCase {
  final UserRepository _repository;

  GetUsersUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getUsers(userId, params);
}
