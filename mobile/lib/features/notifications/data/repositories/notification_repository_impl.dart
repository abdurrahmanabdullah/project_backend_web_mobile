import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/notifications/data/datasources/admin_notification_remote_data_source.dart';
import 'package:flutterbase/features/notifications/data/datasources/user_notification_remote_data_source.dart';
import 'package:flutterbase/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final AdminNotificationRemoteDataSource _adminNotificationRemoteDataSource;
  final UserNotificationRemoteDataSource _userNotificationRemoteDataSource;

  NotificationRepositoryImpl(
    this._adminNotificationRemoteDataSource,
    this._userNotificationRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getNotifications(
          String userId, Map<String, dynamic> params) =>
      guard('GET_NOTIFICATIONS_ERROR',
          () => _adminNotificationRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteNotification(
          String userId, String id) =>
      guard('DELETE_NOTIFICATION_ERROR',
          () => _adminNotificationRemoteDataSource.delete(userId, id));

  @override
  Future<Either<FailureModel, dynamic>> getMyNotifications(
          Map<String, dynamic> params) =>
      guard('GET_MY_NOTIFICATIONS_ERROR',
          () => _userNotificationRemoteDataSource.index(params));
}
