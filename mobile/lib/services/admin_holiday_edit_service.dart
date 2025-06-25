import 'base_service.dart';

class AdminHolidayEditService extends BaseService {
  Future<dynamic> index(String userId, String id) async {
    final result = await get("/admin/holidays/edit/${id}");
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put("/admin/holidays/edit/${id}", params);
    return result;
  }
}
