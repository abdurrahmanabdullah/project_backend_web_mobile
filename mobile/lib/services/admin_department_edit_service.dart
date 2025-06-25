import 'base_service.dart';

class AdminDepartmentEditService extends BaseService {
  Future<dynamic> index(String userId, String id) async {
    final result = await get("/admin/departments/edit/${id}");
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put("/admin/departments/edit/${id}", params);
    return result;
  }
}
