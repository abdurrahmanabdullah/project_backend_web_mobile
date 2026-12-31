import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:http/http.dart' as http;

import 'package:flutterbase/flavor/app_config.dart';

/// Sends one request with a new client. Chucker records it, if it is on.
Future<http.Response> withApiClient(
  Future<http.Response> Function(http.Client client) send,
) async {
  final client =
      AppConfig.useChucker ? ChuckerHttpClient(http.Client()) : http.Client();
  try {
    return await send(client).timeout(
      const Duration(seconds: 15),
      onTimeout: () => throw 'The server did not answer. Please try again.',
    );
  } finally {
    client.close();
  }
}
