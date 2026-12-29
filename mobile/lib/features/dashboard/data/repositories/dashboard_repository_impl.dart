import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/dashboard/data/datasources/dashboard_remote_data_source.dart';
import 'package:flutterbase/features/dashboard/data/datasources/user_dashboard_remote_data_source.dart';
import 'package:flutterbase/features/dashboard/domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource _dashboardRemoteDataSource;
  final UserDashboardRemoteDataSource _userDashboardRemoteDataSource;

  DashboardRepositoryImpl(
    this._dashboardRemoteDataSource,
    this._userDashboardRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getAdminDashboard(String userId) =>
      guard('GET_ADMIN_DASHBOARD_ERROR',
          () => _dashboardRemoteDataSource.index(userId));

  @override
  Future<Either<FailureModel, dynamic>> getUserDashboard() => guard(
      'GET_USER_DASHBOARD_ERROR', () => _userDashboardRemoteDataSource.index());
}
