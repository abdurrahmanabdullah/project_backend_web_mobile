import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminWorkScheduleRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    final result = await get(ApiEndpoint.adminWorkSchedules,
        params: params, withTotal: true);
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove('${ApiEndpoint.adminWorkSchedules}/$id');
    return result;
  }
}
