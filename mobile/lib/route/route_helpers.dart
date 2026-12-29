import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authController = Get.find<AuthController>();
    if (!authController.isAuthenticated.value && route != '/login') {
      return const RouteSettings(name: '/login');
    }
    return null;
  }
}

class AdminMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final authController = Get.find<AuthController>();
    return authController.userRole.value == 'admin'
        ? null
        : const RouteSettings(name: '/home');
  }
}

/// Copies of [routes] that also run [middlewares].
List<GetPage> guardRoutes(
        List<GetPage> routes, List<GetMiddleware> Function() middlewares) =>
    [
      for (final route in routes)
        GetPage(
          name: route.name,
          page: route.page,
          middlewares: [...(route.middlewares ?? []), ...middlewares()],
        ),
    ];
