import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class DashboardRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId) async {
    final result = await get(ApiEndpoint.adminDashboard);
    return result;
  }
}
