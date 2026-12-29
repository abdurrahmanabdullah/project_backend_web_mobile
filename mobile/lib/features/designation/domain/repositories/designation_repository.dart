import 'package:flutterbase/core/common/models/models.dart';

abstract interface class DesignationRepository {
  Future<Either<FailureModel, dynamic>> getDesignations(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteDesignation(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> createDesignation(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getDesignation(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> updateDesignation(
      String userId, String id, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getDesignationCreateData(String userId);
}
