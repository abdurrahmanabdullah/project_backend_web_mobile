import 'base_service.dart';

class AdminStatusEditService extends BaseService {
  Future<dynamic> index(String userId, String id) async {
    final result = await get("/admin/statuses/edit/${id}");
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put("/admin/statuses/edit/${id}", params);
    return result;
  }
}
