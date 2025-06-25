import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'http://localhost:3500/api';
  static String get appName => dotenv.env['APP_NAME'] ?? 'time';
  static bool get debugMode => dotenv.env['APP_DEBUG'] == 'true';
}
