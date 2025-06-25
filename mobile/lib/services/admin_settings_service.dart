import 'base_service.dart';

class AdminSettingsService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/settings");
    return result;
  }

  Future<dynamic> store(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/settings", params);
    return result;
  }
}
