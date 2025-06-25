import 'base_service.dart';

class UserProfileService extends BaseService {
  Future<dynamic> index() async {
    final result = await get("/user/profile");
    return result;
  }

  Future<dynamic> updateProfile(Map<String, dynamic> params) async {
    final result = await post("/user/profile", params);
    return result;
  }
}
