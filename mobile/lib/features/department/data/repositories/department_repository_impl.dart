import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_create_remote_data_source.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_edit_remote_data_source.dart';
import 'package:flutterbase/features/department/data/datasources/admin_department_remote_data_source.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';

class DepartmentRepositoryImpl implements DepartmentRepository {
  final AdminDepartmentRemoteDataSource _adminDepartmentRemoteDataSource;
  final AdminDepartmentCreateRemoteDataSource
      _adminDepartmentCreateRemoteDataSource;
  final AdminDepartmentEditRemoteDataSource
      _adminDepartmentEditRemoteDataSource;

  DepartmentRepositoryImpl(
    this._adminDepartmentRemoteDataSource,
    this._adminDepartmentCreateRemoteDataSource,
    this._adminDepartmentEditRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getDepartments(
          String userId, Map<String, dynamic> params) =>
      guard('GET_DEPARTMENTS_ERROR',
          () => _adminDepartmentRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteDepartment(
          String userId, String id) =>
      guard('DELETE_DEPARTMENT_ERROR',
          () => _adminDepartmentRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> createDepartment(
          String userId, Map<String, dynamic> params) =>
      guard('CREATE_DEPARTMENT_ERROR',
          () => _adminDepartmentCreateRemoteDataSource.create(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> getDepartment(
          String userId, String id) =>
      guard('GET_DEPARTMENT_ERROR',
          () => _adminDepartmentEditRemoteDataSource.index(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> updateDepartment(
          String userId, String id, Map<String, dynamic> params) =>
      guard('UPDATE_DEPARTMENT_ERROR',
          () => _adminDepartmentEditRemoteDataSource.edit(userId, id, params));
}
