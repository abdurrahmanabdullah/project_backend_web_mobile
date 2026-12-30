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
          navigatorKey: AppConfig.isDev ? ChuckerFlutter.navigatorKey : null,
          builder: AppConfig.isDev
              ? (_, child) => ChuckerOverlay(child: child!)
              : null,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode.value,
          initialRoute: '/login',
          getPages: AppRoutes.allRoutes,
          unknownRoute: AppRoutes.notFound,
        ));
  }
}
// void main() async {
//   await dotenv.load(fileName: "../.env");
//   Get.put(AuthController(), permanent: true);
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return GetMaterialApp(
//       title: AppConfig.appName,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//         ),
//       ),
//       initialRoute: '/login',
//       getPages: AppRoutes.allRoutes,
//     );
//   }
// }
