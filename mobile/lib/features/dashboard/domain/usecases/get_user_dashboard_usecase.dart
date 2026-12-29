import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/dashboard/domain/repositories/dashboard_repository.dart';

class GetUserDashboardUseCase {
  final DashboardRepository _repository;

  GetUserDashboardUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call() =>
      _repository.getUserDashboard();
}
