import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/late_application/domain/repositories/late_application_repository.dart';

class GetLateApplicationsUseCase {
  final LateApplicationRepository _repository;

  GetLateApplicationsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getLateApplications(userId, params);
}
