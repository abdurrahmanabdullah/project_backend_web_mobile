import 'base_service.dart';

class AdminDesignationEditService extends BaseService {
  Future<dynamic> index(String userId, String id) async {
    final result = await get("/admin/designations/edit/${id}");
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put("/admin/designations/edit/${id}", params);
    return result;
  }
}
