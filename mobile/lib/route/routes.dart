import 'package:get/get.dart';

import 'package:flutterbase/route/route_helpers.dart';
import 'package:flutterbase/route/route_modules/auth_routes.dart';
import 'package:flutterbase/route/route_modules/feature_routes.dart';
import 'package:flutterbase/route/route_modules/shell_routes.dart';

class AppRoutes {
  static final List<GetPage> allRoutes = [
    ...authRoutes,
    ...guardRoutes(userShellRoutes, () => [AuthMiddleware()]),
    ...guardRoutes(
      [...adminShellRoutes, ...adminFeatureRoutes],
      () => [AuthMiddleware(), AdminMiddleware()],
    ),
  ];
}
