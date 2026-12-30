import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:http/http.dart' as http;

import 'package:flutterbase/flavor/app_config.dart';

/// Sends one request with a new client. In dev, Chucker records it.
Future<http.Response> withApiClient(
  Future<http.Response> Function(http.Client client) send,
) async {
  final client =
      AppConfig.isDev ? ChuckerHttpClient(http.Client()) : http.Client();
  try {
    return await send(client);
  } finally {
    client.close();
  }
}
