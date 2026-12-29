import 'package:flutterbase/core/common/models/models.dart';

abstract interface class DepartmentRepository {
  Future<Either<FailureModel, dynamic>> getDepartments(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteDepartment(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> createDepartment(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> getDepartment(String userId, String id);

  Future<Either<FailureModel, dynamic>> updateDepartment(
      String userId, String id, Map<String, dynamic> params);
}
