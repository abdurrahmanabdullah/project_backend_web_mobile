// import 'base_service.dart';

// class AdminAttendanceRemoteDataSource extends BaseRemoteDataSource {
//   Future<dynamic> index(String userId, Map<String, dynamic> params) async {
//     final result = await get("/admin/attendances");
//     return result;
//   }

//   Future<dynamic> delete(String userId, String id) async {
//     final result = await remove("/admin/attendances/${id}");
//     return result;
//   }
// }

import 'package:flutterbase/core/network/base_remote_data_source.dart';
import 'package:flutterbase/core/network/endpoints/api_endpoint.dart';

class AdminAttendanceRemoteDataSource extends BaseRemoteDataSource {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    // Build query parameters
    String queryString = '';
    if (params.isNotEmpty) {
      queryString = '?${params.entries
              .where((entry) =>
                  entry.value != null && entry.value.toString().isNotEmpty)
              .map((entry) => '${entry.key}=${entry.value}')
              .join('&')}';
    }

    final result = await get('${ApiEndpoint.adminAttendances}$queryString');
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove('${ApiEndpoint.adminAttendances}/$id');
    return result;
  }

  Future<dynamic> search(String userId, String query,
      {int page = 1, int limit = 10}) async {
    final params = {
      'search': query,
      'page': page.toString(),
      'limit': limit.toString(),
    };

    String queryString = '?${params.entries
            .where((entry) =>
                entry.value.toString().isNotEmpty)
            .map((entry) => '${entry.key}=${entry.value}')
            .join('&')}';

    final result =
        await get('${ApiEndpoint.adminAttendancesSearch}$queryString');
    return result;
  }
}
