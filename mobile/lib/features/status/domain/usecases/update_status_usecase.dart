import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';

class UpdateStatusUseCase {
  final StatusRepository _repository;

  UpdateStatusUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, String id, Map<String, dynamic> params) =>
      _repository.updateStatus(userId, id, params);
}
