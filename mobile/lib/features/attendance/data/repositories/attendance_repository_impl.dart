import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/attendance/data/datasources/admin_attendance_remote_data_source.dart';
import 'package:flutterbase/features/attendance/data/datasources/user_attendance_remote_data_source.dart';
import 'package:flutterbase/features/attendance/domain/repositories/attendance_repository.dart';

class AttendanceRepositoryImpl implements AttendanceRepository {
  final AdminAttendanceRemoteDataSource _adminAttendanceRemoteDataSource;
  final UserAttendanceRemoteDataSource _userAttendanceRemoteDataSource;

  AttendanceRepositoryImpl(
    this._adminAttendanceRemoteDataSource,
    this._userAttendanceRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getAttendances(
          String userId, Map<String, dynamic> params) =>
      guard('GET_ATTENDANCES_ERROR',
          () => _adminAttendanceRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteAttendance(
          String userId, String id) =>
      guard('DELETE_ATTENDANCE_ERROR',
          () => _adminAttendanceRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> getMyAttendances(
          Map<String, dynamic> params) =>
      guard('GET_MY_ATTENDANCES_ERROR',
          () => _userAttendanceRemoteDataSource.index(params));
}
