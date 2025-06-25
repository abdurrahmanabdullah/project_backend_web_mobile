import 'base_service.dart';

class AdminAttendanceService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/attendances");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/attendances/${id}");
    return result;
  }
}
