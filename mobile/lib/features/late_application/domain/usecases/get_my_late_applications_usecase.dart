import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/late_application/domain/repositories/late_application_repository.dart';

class GetMyLateApplicationsUseCase {
  final LateApplicationRepository _repository;

  GetMyLateApplicationsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(Map<String, dynamic> params) =>
      _repository.getMyLateApplications(params);
}
