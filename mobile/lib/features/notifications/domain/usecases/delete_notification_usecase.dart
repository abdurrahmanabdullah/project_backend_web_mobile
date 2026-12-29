import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/notifications/domain/repositories/notification_repository.dart';

class DeleteNotificationUseCase {
  final NotificationRepository _repository;

  DeleteNotificationUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteNotification(userId, id);
}
