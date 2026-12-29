import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminSettingsRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId) async {
    final result = await get(ApiEndpoint.adminSettings);
    return result;
  }

  Future<dynamic> store(String userId, Map<String, dynamic> params) async {
    final result = await post(ApiEndpoint.adminSettings, params);
    return result;
  }
}
