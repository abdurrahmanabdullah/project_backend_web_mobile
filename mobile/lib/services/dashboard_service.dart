import 'base_service.dart';

class DashboardService extends BaseService {
  Future<dynamic> index(String userId) async {
    final result = await get("/admin/dashboard");
    return result;
  }
}
