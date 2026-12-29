import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';

class DeleteStatusUseCase {
  final StatusRepository _repository;

  DeleteStatusUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteStatus(userId, id);
}
