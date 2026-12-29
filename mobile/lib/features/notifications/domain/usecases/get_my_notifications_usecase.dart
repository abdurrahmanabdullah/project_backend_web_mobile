import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/notifications/domain/repositories/notification_repository.dart';

class GetMyNotificationsUseCase {
  final NotificationRepository _repository;

  GetMyNotificationsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(Map<String, dynamic> params) =>
      _repository.getMyNotifications(params);
}
