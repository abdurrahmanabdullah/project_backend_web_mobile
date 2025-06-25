import 'base_service.dart';

class UserLateApplicationService extends BaseService {
  Future<dynamic> index(Map<String, dynamic> params) async {
    final result = await get("/user/late-applications");
    return result;
  }
}
