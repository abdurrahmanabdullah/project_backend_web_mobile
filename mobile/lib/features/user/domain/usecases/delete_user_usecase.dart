import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/user/domain/repositories/user_repository.dart';

class DeleteUserUseCase {
  final UserRepository _repository;

  DeleteUserUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteUser(userId, id);
}
