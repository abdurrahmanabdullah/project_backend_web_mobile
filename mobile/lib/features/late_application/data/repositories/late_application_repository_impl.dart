import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/late_application/data/datasources/admin_late_application_remote_data_source.dart';
import 'package:flutterbase/features/late_application/data/datasources/user_apply_late_remote_data_source.dart';
import 'package:flutterbase/features/late_application/data/datasources/user_late_application_remote_data_source.dart';
import 'package:flutterbase/features/late_application/domain/repositories/late_application_repository.dart';

class LateApplicationRepositoryImpl implements LateApplicationRepository {
  final AdminLateApplicationRemoteDataSource
      _adminLateApplicationRemoteDataSource;
  final UserLateApplicationRemoteDataSource
      _userLateApplicationRemoteDataSource;
  final UserApplyLateRemoteDataSource _userApplyLateRemoteDataSource;

  LateApplicationRepositoryImpl(
    this._adminLateApplicationRemoteDataSource,
    this._userLateApplicationRemoteDataSource,
    this._userApplyLateRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getLateApplications(
          String userId, Map<String, dynamic> params) =>
      guard('GET_LATE_APPLICATIONS_ERROR',
          () => _adminLateApplicationRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteLateApplication(
          String userId, String id) =>
      guard('DELETE_LATE_APPLICATION_ERROR',
          () => _adminLateApplicationRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> getMyLateApplications(
          Map<String, dynamic> params) =>
      guard('GET_MY_LATE_APPLICATIONS_ERROR',
          () => _userLateApplicationRemoteDataSource.index(params));

  @override
  Future<Either<FailureModel, dynamic>> applyLate(
          Map<String, dynamic> params) =>
      guard('APPLY_LATE_ERROR',
          () => _userApplyLateRemoteDataSource.create(params));
}
