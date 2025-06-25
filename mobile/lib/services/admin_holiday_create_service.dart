import 'base_service.dart';

class AdminHolidayCreateService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/holidays/create");
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post("/admin/holidays/create", params);
    return result;
  }
}
