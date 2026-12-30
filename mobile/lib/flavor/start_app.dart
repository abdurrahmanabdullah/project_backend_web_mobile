import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';

import 'package:flutterbase/app.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';

/// Shared by every entry point: main.dart, main_dev.dart and main_prod.dart.
Future<void> startApp(Flavor flavor) async {
  AppConfig.flavor = flavor;
  // A dev APK built in release mode shows Chucker too
  ChuckerFlutter.showOnRelease = AppConfig.isDev;

  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  initDependencies();
  Get.put(AuthController(), permanent: true);
  Get.put(ThemeController(), permanent: true);
  runApp(const MyApp());
}
