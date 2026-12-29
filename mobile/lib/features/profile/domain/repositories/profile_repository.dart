import 'package:flutterbase/core/common/models/models.dart';

abstract interface class ProfileRepository {
  Future<Either<FailureModel, dynamic>> getUserProfile();

  Future<Either<FailureModel, dynamic>> updateUserProfile(
      Map<String, dynamic> params);
}
