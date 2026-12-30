import 'package:flutter/foundation.dart';

import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/flavor/start_app.dart';

/// Used when no entry point is named: `flutter run` starts dev,
/// a release build is prod.
void main() => startApp(kReleaseMode ? Flavor.prod : Flavor.dev);
