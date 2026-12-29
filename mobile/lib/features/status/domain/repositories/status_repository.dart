import 'package:flutterbase/core/common/models/models.dart';

abstract interface class StatusRepository {
  Future<Either<FailureModel, dynamic>> getStatuses(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteStatus(String userId, String id);

  Future<Either<FailureModel, dynamic>> createStatus(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getStatus(String userId, String id);

  Future<Either<FailureModel, dynamic>> updateStatus(
      String userId, String id, Map<String, dynamic> params);
}
