import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
  ThemeMode _themeMode = ThemeMode.system;

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return Obx(() => GetMaterialApp(
          title: AppConfig.appName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeController.themeMode.value,
          initialRoute: '/login',
          getPages: AppRoutes.allRoutes,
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
