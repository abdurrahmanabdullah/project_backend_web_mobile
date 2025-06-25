import 'base_service.dart';

class AdminLateApplicationService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get("/admin/late-applications");
    return result;
  }
}
