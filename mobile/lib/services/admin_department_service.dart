import 'base_service.dart';

class AdminDepartmentService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/departments");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/departments/${id}");
    return result;
  }
}
