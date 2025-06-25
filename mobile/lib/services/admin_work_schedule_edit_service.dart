import 'base_service.dart';

class AdminWorkScheduleEditService extends BaseService {
  Future<dynamic> index(String userId, String id) async {
    final result = await get("/admin/work-schedules/edit/${id}");
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put("/admin/work-schedules/edit/${id}", params);
    return result;
  }
}
