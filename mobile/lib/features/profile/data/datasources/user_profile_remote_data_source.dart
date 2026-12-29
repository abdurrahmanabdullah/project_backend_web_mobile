import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class UserProfileRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index() async {
    final result = await get(ApiEndpoint.userProfile);
    return result;
  }

  Future<dynamic> updateProfile(Map<String, dynamic> params) async {
    final result = await post(ApiEndpoint.userProfile, params);
    return result;
  }
}
