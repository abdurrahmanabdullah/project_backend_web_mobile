import 'package:get/get.dart';

import 'package:flutterbase/core/common/widgets/not_found_page.dart';
import 'package:flutterbase/features/home/presentation/pages/home_page.dart';
import 'package:flutterbase/route/route_helpers.dart';
import 'package:flutterbase/route/route_modules/auth_routes.dart';
import 'package:flutterbase/route/route_modules/feature_routes.dart';
import 'package:flutterbase/route/route_modules/laundry_routes.dart';
import 'package:flutterbase/route/route_modules/shell_routes.dart';

class AppRoutes {
  /// Shown for buttons that lead to a page the app does not have yet.
  static final GetPage notFound =
      GetPage(name: '/not-found', page: () => const NotFoundPage());

  static final List<GetPage> allRoutes = [
    ...authRoutes,
    ...laundryPublicRoutes,
    ...guardRoutes(
      [GetPage(name: '/home', page: () => const HomePage())],
      () => [AuthMiddleware()],
    ),
    ...guardRoutes(laundryRoutes, () => [AuthMiddleware()]),
    ...guardRoutes(userShellRoutes, () => [AuthMiddleware()]),
    ...guardRoutes(
      [...adminShellRoutes, ...adminFeatureRoutes],
      () => [AuthMiddleware(), AdminMiddleware()],
    ),
  ];
}
