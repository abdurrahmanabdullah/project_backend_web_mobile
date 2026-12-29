import 'package:flutterbase/core/common/models/models.dart';

abstract interface class UserRepository {
  Future<Either<FailureModel, dynamic>> getUsers(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteUser(String userId, String id);
}
