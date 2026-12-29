import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetAdminDashboardUseCase {
  final DashboardRepository _repository;

  GetAdminDashboardUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId) =>
      _repository.getAdminDashboard(userId);
}
