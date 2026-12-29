import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_create_remote_data_source.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_edit_remote_data_source.dart';
import 'package:flutterbase/features/holiday/data/datasources/admin_holiday_remote_data_source.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class HolidayRepositoryImpl implements HolidayRepository {
  final AdminHolidayRemoteDataSource _adminHolidayRemoteDataSource;
  final AdminHolidayCreateRemoteDataSource _adminHolidayCreateRemoteDataSource;
  final AdminHolidayEditRemoteDataSource _adminHolidayEditRemoteDataSource;

  HolidayRepositoryImpl(
    this._adminHolidayRemoteDataSource,
    this._adminHolidayCreateRemoteDataSource,
    this._adminHolidayEditRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getHolidays(
          String userId, Map<String, dynamic> params) =>
      guard('GET_HOLIDAYS_ERROR',
          () => _adminHolidayRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteHoliday(
          String userId, String id) =>
      guard('DELETE_HOLIDAY_ERROR',
          () => _adminHolidayRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> createHoliday(
          String userId, Map<String, dynamic> params) =>
      guard('CREATE_HOLIDAY_ERROR',
          () => _adminHolidayCreateRemoteDataSource.create(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> getHoliday(String userId, String id) =>
      guard('GET_HOLIDAY_ERROR',
          () => _adminHolidayEditRemoteDataSource.index(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> updateHoliday(
          String userId, String id, Map<String, dynamic> params) =>
      guard('UPDATE_HOLIDAY_ERROR',
          () => _adminHolidayEditRemoteDataSource.edit(userId, id, params));
}
