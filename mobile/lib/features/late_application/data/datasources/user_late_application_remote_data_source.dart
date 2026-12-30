import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class UserLateApplicationRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(Map<String, dynamic> params) async {
    final result = await get(ApiEndpoint.userLateApplications, params: params);
    return result;
  }
}
