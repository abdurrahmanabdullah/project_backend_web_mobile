import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class UserDashboardRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index() async {
    final result = await get(ApiEndpoint.userDashboard);
    return result;
  }
}
