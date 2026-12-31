import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Flavor { dev, prod }

class AppConfig {
  /// Set once by [startApp]. Prod unless told otherwise, so that the
  /// developer tools can never be on by accident.
  static Flavor flavor = Flavor.prod;

  /// While the laundry pages use sample data, any email and password can log
  /// in, without the server. Set to false once the pages use the real API.
  static bool demoLogin = true;

  /// Chucker (the network inspector and its purple button) is turned off.
  /// Use the commented line instead to have it in dev again.
  static bool showChucker = false;
  // static bool showChucker = true;

  static bool get useChucker => isDev && showChucker;

  /// Gets the WhatsApp message when an order is confirmed.
  static const orderWhatsAppNumber = '01794649556';

  static bool get isDev => flavor == Flavor.dev;
  static bool get isProd => flavor == Flavor.prod;

  static String get apiBaseUrl =>
      dotenv.env['API_BASE_URL'] ?? 'http://localhost:3500/api';
  static String get appName => dotenv.env['APP_NAME'] ?? 'White Plus Plus';
  static bool get debugMode => dotenv.env['APP_DEBUG'] == 'true';
}
