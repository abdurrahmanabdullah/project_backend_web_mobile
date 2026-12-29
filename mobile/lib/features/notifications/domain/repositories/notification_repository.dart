import 'package:flutterbase/core/common/models/models.dart';

abstract interface class NotificationRepository {
  Future<Either<FailureModel, dynamic>> getNotifications(
      String userId, Map<String, dynamic> params);

  Future<Either<FailureModel, dynamic>> deleteNotification(
      String userId, String id);

  Future<Either<FailureModel, dynamic>> getMyNotifications(
      Map<String, dynamic> params);
}
