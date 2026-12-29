import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminWorkScheduleCreateRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId) async {
    final result = await get(ApiEndpoint.adminWorkSchedulesCreate);
    return result;
  }

  Future<dynamic> create(String userId, Map<String, dynamic> params) async {
    final result = await post(ApiEndpoint.adminWorkSchedulesCreate, params);
    return result;
  }
}
