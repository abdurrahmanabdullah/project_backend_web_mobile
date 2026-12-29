import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class UpdateDesignationUseCase {
  final DesignationRepository _repository;

  UpdateDesignationUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, String id, Map<String, dynamic> params) =>
      _repository.updateDesignation(userId, id, params);
}
