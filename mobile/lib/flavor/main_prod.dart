import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/flavor/start_app.dart';

/// Production, without developer tools.
void main() => startApp(Flavor.prod);
