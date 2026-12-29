import 'package:flutterbase/core/common/models/models.dart';

abstract interface class DashboardRepository {
  Future<Either<FailureModel, dynamic>> getAdminDashboard(String userId);

  Future<Either<FailureModel, dynamic>> getUserDashboard();
}
