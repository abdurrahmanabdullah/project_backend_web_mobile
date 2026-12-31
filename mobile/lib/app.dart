import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/chucker_overlay.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/route/routes.dart';
import 'package:flutterbase/theme/app_theme.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  void changeTheme(ThemeMode themeMode) {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(() => GetMaterialApp(
          title: AppConfig.appName,
          navigatorKey:
              AppConfig.useChucker ? ChuckerFlutter.navigatorKey : null,
          builder: AppConfig.useChucker
              ? (_, child) => ChuckerOverlay(child: child!)
              : null,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode.value,
          initialRoute: '/splash',
          getPages: AppRoutes.allRoutes,
          unknownRoute: AppRoutes.notFound,
        ));
  }
}
