import 'base_service.dart';

class UserNotificationService extends BaseService {
  Future<dynamic> index(Map<String, dynamic> params) async {
    final result = await get("/user/notifications");
    return result;
  }
}
