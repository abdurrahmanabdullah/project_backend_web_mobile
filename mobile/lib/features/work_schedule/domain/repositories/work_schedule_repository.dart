import 'package:flutterbase/core/common/models/models.dart';

abstract interface class WorkScheduleRepository {
  Future<Either<FailureModel, dynamic>> getWorkSchedules(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteWorkSchedule(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> createWorkSchedule(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getWorkSchedule(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> updateWorkSchedule(
      String userId, String id, Map<String, dynamic> params);
}
