import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class GetDesignationsUseCase {
  final DesignationRepository _repository;

  GetDesignationsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getDesignations(userId, params);
}
