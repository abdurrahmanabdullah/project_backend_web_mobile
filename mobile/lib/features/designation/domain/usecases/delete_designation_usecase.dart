import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class DeleteDesignationUseCase {
  final DesignationRepository _repository;

  DeleteDesignationUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteDesignation(userId, id);
}
