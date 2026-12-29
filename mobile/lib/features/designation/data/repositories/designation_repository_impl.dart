import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_create_remote_data_source.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_edit_remote_data_source.dart';
import 'package:flutterbase/features/designation/data/datasources/admin_designation_remote_data_source.dart';
import 'package:flutterbase/features/designation/domain/repositories/designation_repository.dart';

class DesignationRepositoryImpl implements DesignationRepository {
  final AdminDesignationRemoteDataSource _adminDesignationRemoteDataSource;
  final AdminDesignationCreateRemoteDataSource
      _adminDesignationCreateRemoteDataSource;
  final AdminDesignationEditRemoteDataSource
      _adminDesignationEditRemoteDataSource;

  DesignationRepositoryImpl(
    this._adminDesignationRemoteDataSource,
    this._adminDesignationCreateRemoteDataSource,
    this._adminDesignationEditRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getDesignations(
          String userId, Map<String, dynamic> params) =>
      guard('GET_DESIGNATIONS_ERROR',
          () => _adminDesignationRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteDesignation(
          String userId, String id) =>
      guard('DELETE_DESIGNATION_ERROR',
          () => _adminDesignationRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> createDesignation(
          String userId, Map<String, dynamic> params) =>
      guard('CREATE_DESIGNATION_ERROR',
          () => _adminDesignationCreateRemoteDataSource.create(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> getDesignation(
          String userId, String id) =>
      guard('GET_DESIGNATION_ERROR',
          () => _adminDesignationEditRemoteDataSource.index(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> updateDesignation(
          String userId, String id, Map<String, dynamic> params) =>
      guard('UPDATE_DESIGNATION_ERROR',
          () => _adminDesignationEditRemoteDataSource.edit(userId, id, params));

  @override
  Future<Either<FailureModel, dynamic>> getDesignationCreateData(
          String userId) =>
      guard('GET_DESIGNATION_CREATE_DATA_ERROR',
          () => _adminDesignationCreateRemoteDataSource.index(userId));
}
