import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminDepartmentEditRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId, String id) async {
    final result = await get('${ApiEndpoint.adminDepartmentsEdit}/$id');
    return result;
  }

  Future<dynamic> edit(
      String userId, String id, Map<String, dynamic> params) async {
    final result = await put('${ApiEndpoint.adminDepartmentsEdit}/$id', params);
    return result;
  }
}
