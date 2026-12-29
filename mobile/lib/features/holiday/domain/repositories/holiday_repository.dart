import 'package:flutterbase/core/common/models/models.dart';

abstract interface class HolidayRepository {
  Future<Either<FailureModel, dynamic>> getHolidays(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteHoliday(String userId, String id);

  Future<Either<FailureModel, dynamic>> createHoliday(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getHoliday(String userId, String id);

  Future<Either<FailureModel, dynamic>> updateHoliday(
      String userId, String id, Map<String, dynamic> params);
}
