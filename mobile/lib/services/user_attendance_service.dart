import 'base_service.dart';

class UserAttendanceService extends BaseService {
  Future<dynamic> index(Map<String, dynamic> params) async {
    final result = await get("/user/attendances");
    return result;
  }
}
