import 'base_service.dart';

class AdminDesignationService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/designations");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/designations/${id}");
    return result;
  }
}
