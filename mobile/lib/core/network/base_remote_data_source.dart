import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:flutterbase/core/services/credential_service.dart';
import 'package:flutterbase/flavor/app_config.dart';

class BaseRemoteDataSource {
  final String baseUrl = AppConfig.apiBaseUrl;
  final credentialService = const CredentialService();

  Future<dynamic> get(String endpoint, [Map<String, dynamic>? params]) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await http.get(uri, headers: headers);
    return handleResponse(response);
  }

  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await http.post(
      uri,
      headers: headers,
      body: json.encode(data),
    );
    return handleResponse(response);
  }

  Future<dynamic> put(String endpoint, Map<String, dynamic> data) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await http.put(
      uri,
      headers: headers,
      body: json.encode(data),
    );
    return handleResponse(response);
  }

  Future<dynamic> remove(String endpoint) async {
    final token = await credentialService.getAccessToken();
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final uri = Uri.parse('$baseUrl/${endpoint.replaceAll(RegExp('^/+'), '')}');
    final response = await http.delete(uri, headers: headers);
    return handleResponse(response);
  }

  Future<dynamic> handleResponse(http.Response response) async {
    final data = json.decode(response.body);
    if (response.statusCode >= 400) {
      throw data['message'] ?? 'An error occurred';
    }
    return data;
  }
}
