import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/late_application/domain/repositories/late_application_repository.dart';

class DeleteLateApplicationUseCase {
  final LateApplicationRepository _repository;

  DeleteLateApplicationUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteLateApplication(userId, id);
}
