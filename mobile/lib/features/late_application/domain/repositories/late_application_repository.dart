import 'package:flutterbase/core/common/models/models.dart';

abstract interface class LateApplicationRepository {
  Future<Either<FailureModel, dynamic>> getLateApplications(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteLateApplication(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> getMyLateApplications(
      Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> applyLate(Map<String, dynamic> params);
}
