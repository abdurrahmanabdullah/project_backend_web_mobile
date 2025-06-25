import 'base_service.dart';

class AdminDepartmentCreateService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/departments/create");
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/departments/create", params);
    return result;
  }
}
