import 'base_service.dart';

class UserDashboardService extends BaseService {
  Future<dynamic> index() async {
    final result = await get("/user/dashboard");
    return result;
  }
}
