import 'base_service.dart';

class AdminStatusCreateService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/statuses/create");
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/statuses/create", params);
    return result;
  }
}
