import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_create_remote_data_source.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_edit_remote_data_source.dart';
import 'package:flutterbase/features/status/data/datasources/admin_status_remote_data_source.dart';
import 'package:flutterbase/features/status/domain/repositories/status_repository.dart';

class StatusRepositoryImpl implements StatusRepository {
  final AdminStatusRemoteDataSource _adminStatusRemoteDataSource;
  final AdminStatusCreateRemoteDataSource _adminStatusCreateRemoteDataSource;
  final AdminStatusEditRemoteDataSource _adminStatusEditRemoteDataSource;

  StatusRepositoryImpl(
    this._adminStatusRemoteDataSource,
    this._adminStatusCreateRemoteDataSource,
    this._adminStatusEditRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getStatuses(
          String userId, Map<String, dynamic> params) =>
      guard('GET_STATUSES_ERROR',
          () => _adminStatusRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteStatus(
          String userId, String id) =>
      guard('DELETE_STATUS_ERROR',
          () => _adminStatusRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> createStatus(
          String userId, Map<String, dynamic> params) =>
      guard('CREATE_STATUS_ERROR',
          () => _adminStatusCreateRemoteDataSource.create(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> getStatus(String userId, String id) =>
      guard('GET_STATUS_ERROR',
          () => _adminStatusEditRemoteDataSource.index(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> updateStatus(
          String userId, String id, Map<String, dynamic> params) =>
      guard('UPDATE_STATUS_ERROR',
          () => _adminStatusEditRemoteDataSource.edit(userId, id, params));
}
