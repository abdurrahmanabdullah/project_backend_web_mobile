import 'package:flutterbase/core/common/models/models.dart';

abstract interface class AttendanceRepository {
  Future<Either<FailureModel, dynamic>> getAttendances(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteAttendance(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> getMyAttendances(
      Map<String, dynamic> params);
}
