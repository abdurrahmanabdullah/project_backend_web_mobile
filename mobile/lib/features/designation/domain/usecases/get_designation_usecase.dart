import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class GetDesignationUseCase {
  final DesignationRepository _repository;

  GetDesignationUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.getDesignation(userId, id);
}
