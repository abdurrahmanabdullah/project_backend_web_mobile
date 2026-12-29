import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_create_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_edit_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/data/datasources/admin_work_schedule_remote_data_source.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';

class WorkScheduleRepositoryImpl implements WorkScheduleRepository {
  final AdminWorkScheduleRemoteDataSource _adminWorkScheduleRemoteDataSource;
  final AdminWorkScheduleCreateRemoteDataSource
      _adminWorkScheduleCreateRemoteDataSource;
  final AdminWorkScheduleEditRemoteDataSource
      _adminWorkScheduleEditRemoteDataSource;

  WorkScheduleRepositoryImpl(
    this._adminWorkScheduleRemoteDataSource,
    this._adminWorkScheduleCreateRemoteDataSource,
    this._adminWorkScheduleEditRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getWorkSchedules(
          String userId, Map<String, dynamic> params) =>
      guard('GET_WORK_SCHEDULES_ERROR',
          () => _adminWorkScheduleRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteWorkSchedule(
          String userId, String id) =>
      guard('DELETE_WORK_SCHEDULE_ERROR',
          () => _adminWorkScheduleRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> createWorkSchedule(
          String userId, Map<String, dynamic> params) =>
      guard(
          'CREATE_WORK_SCHEDULE_ERROR',
          () =>
              _adminWorkScheduleCreateRemoteDataSource.create(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> getWorkSchedule(
          String userId, String id) =>
      guard('GET_WORK_SCHEDULE_ERROR',
          () => _adminWorkScheduleEditRemoteDataSource.index(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> updateWorkSchedule(
          String userId, String id, Map<String, dynamic> params) =>
      guard(
          'UPDATE_WORK_SCHEDULE_ERROR',
          () =>
              _adminWorkScheduleEditRemoteDataSource.edit(userId, id, params));
}
