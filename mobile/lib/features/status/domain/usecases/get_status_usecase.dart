import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';

class GetStatusUseCase {
  final StatusRepository _repository;

  GetStatusUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.getStatus(userId, id);
}
