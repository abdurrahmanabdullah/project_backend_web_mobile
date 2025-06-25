import 'base_service.dart';

class AdminWorkScheduleService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/work-schedules");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/work-schedules/${id}");
    return result;
  }
}
