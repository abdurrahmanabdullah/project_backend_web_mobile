import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class UserApplyLateRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index() async {
    final result = await get(ApiEndpoint.userApplyLate);
    return result;
  }

  Future<dynamic> create(Map<String, dynamic> params) async {
    final result = await post(ApiEndpoint.userApplyLate, params);
    return result;
  }
}
