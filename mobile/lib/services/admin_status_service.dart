import 'base_service.dart';

class AdminStatusService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/statuses");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/statuses/${id}");
    return result;
  }
}
