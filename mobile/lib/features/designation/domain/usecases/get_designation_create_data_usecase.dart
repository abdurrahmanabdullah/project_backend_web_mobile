import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class GetDesignationCreateDataUseCase {
  final DesignationRepository _repository;

  GetDesignationCreateDataUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId) =>
      _repository.getDesignationCreateData(userId);
}
