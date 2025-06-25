import 'base_service.dart';

class AdminDesignationCreateService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/designations/create");
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/designations", params);
    return result;
  }
}
