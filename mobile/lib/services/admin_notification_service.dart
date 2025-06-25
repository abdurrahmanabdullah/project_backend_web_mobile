import 'base_service.dart';

class AdminNotificationService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/notifications");
    return result;
  }
}
