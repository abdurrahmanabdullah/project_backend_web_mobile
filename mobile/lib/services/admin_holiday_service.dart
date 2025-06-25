import 'base_service.dart';

class AdminHolidayService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/holidays");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/holidays/${id}");
    return result;
  }
}
