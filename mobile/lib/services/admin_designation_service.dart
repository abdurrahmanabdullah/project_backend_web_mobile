import 'base_service.dart';

class AdminDesignationService extends BaseService {
  Future<dynamic> index(String userId, Map<String, dynamic> params) async {
    // Build query parameters
    String queryString = '';
    if (params.isNotEmpty) {
      queryString = '?' +
          params.entries
              .where((entry) =>
                  entry.value != null && entry.value.toString().isNotEmpty)
              .map((entry) => '${entry.key}=${entry.value}')
              .join('&');
    }

    final result = await get("/admin/designations$queryString");
    return result;
  }

  Future<dynamic> delete(String userId, String id) async {
    final result = await remove("/admin/designations/$id");
    return result;
  }

  Future<dynamic> search(String userId, String query,
      {int page = 1, int limit = 10}) async {
    final params = {
      'search': query,
      'page': page.toString(),
      'limit': limit.toString(),
    };

    String queryString = '?' +
        params.entries
            .where((entry) =>
                entry.value != null && entry.value.toString().isNotEmpty)
            .map((entry) => '${entry.key}=${entry.value}')
            .join('&');

    final result = await get("/admin/designations/search$queryString");
    return result;
  }
}
// class AdminDesignationService extends BaseService {
//   Future<dynamic> index(String userId, Map<String, dynamic> params) async {
//     final result = await get("/admin/designations");
//     return result;
//   }

//   Future<dynamic> delete(String userId, String id) async {
//     final result = await remove("/admin/designations/${id}");
//     return result;
//   }
// }
