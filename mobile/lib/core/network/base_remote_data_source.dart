import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:flutterbase/core/network/api_client.dart';
import 'package:flutterbase/core/services/credential_service.dart';
import 'package:flutterbase/flavor/app_config.dart';

class BaseRemoteDataSource {
  final String baseUrl = AppConfig.apiBaseUrl;
  final credentialService = const CredentialService();

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? params,
    bool withTotal = false,
  }) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse(
        '$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}${_query(params)}');
    final response =
        await withApiClient((client) => client.get(uri, headers: headers));
    final data = await handleResponse(response);

    // Lists carry the total number of records in a header, for the page buttons
    final total = int.tryParse(response.headers['x-total-count'] ?? '');
    return withTotal && data is List
        ? {'data': data, 'total': total ?? data.length}
        : data;
  }

  /// `?page=1&search=a%20b`, without the empty values.
  static String _query(Map<String, dynamic>? params) {
    final query = {
      for (final entry in (params ?? const {}).entries)
        if (entry.value != null && '${entry.value}'.isNotEmpty)
          entry.key: '${entry.value}',
    };
    return query.isEmpty ? '' : '?${Uri(queryParameters: query).query}';
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await withApiClient((client) => client.post(
          uri,
          headers: headers,
          body: json.encode(data),
        ));
    return handleResponse(response);
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await withApiClient((client) => client.put(
          uri,
          headers: headers,
          body: json.encode(data),
        ));
    return handleResponse(response);
  }

  Future<dynamic> remove(String endpoint) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response =
        await withApiClient((client) => client.delete(uri, headers: headers));
    return handleResponse(response);
  }

  Future<dynamic> handleResponse(http.Response response) async {
    dynamic data;
    try {
      data = json.decode(response.body);
    } on FormatException {
      throw 'The server sent an unexpected answer (${response.statusCode}).';
    }
    if (response.statusCode >= 400) {
      throw (data is Map ? data['message'] : null) ?? 'An error occurred';
    }
    return data;
  }
}
