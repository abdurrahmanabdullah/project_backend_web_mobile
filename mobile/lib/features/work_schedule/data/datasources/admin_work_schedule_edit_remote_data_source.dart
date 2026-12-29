import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminWorkScheduleEditRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId, String id) async {
    final result = await get('${ApiEndpoint.adminWorkSchedulesEdit}/$id');
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result =
        await put('${ApiEndpoint.adminWorkSchedulesEdit}/$id', params);
    return result;
  }
}
