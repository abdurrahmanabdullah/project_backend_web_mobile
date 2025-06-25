import 'base_service.dart';

class AdminWorkScheduleCreateService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/work-schedules/create");
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/work-schedules/create", params);
    return result;
  }
}
