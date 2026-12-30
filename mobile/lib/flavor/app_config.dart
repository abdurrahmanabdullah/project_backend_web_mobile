import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Flavor { dev, prod }

class AppConfig {
  /// Set once by [startApp]. Prod unless told otherwise, so that the
  /// developer tools can never be on by accident.
  static Flavor flavor = Flavor.prod;

  static bool get isDev => flavor == Flavor.dev;
  static bool get isProd => flavor == Flavor.prod;

  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'http://localhost:3500/api';
  static String get appName => dotenv.env['APP_NAME'] ?? 'time';
  static bool get debugMode => dotenv.env['APP_DEBUG'] == 'true';
}
