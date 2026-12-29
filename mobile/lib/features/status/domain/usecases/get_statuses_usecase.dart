import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';

class GetStatusesUseCase {
  final StatusRepository _repository;

  GetStatusesUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getStatuses(userId, params);
}
