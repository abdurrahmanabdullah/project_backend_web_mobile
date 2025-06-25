import 'base_service.dart';

class UserApplyLateService extends BaseService {
  Future<dynamic> index() async {
    final result = await get("/user/apply-late");
    return result;
  }

  Future<dynamic> create(Map<String, dynamic> params) async {
    final result = await post("/user/apply-late", params);
    return result;
  }
}
