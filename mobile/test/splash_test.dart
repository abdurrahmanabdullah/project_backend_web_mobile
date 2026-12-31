import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/app.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/core/services/credential_service.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/pages/login_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/splash_page.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

/// Starts the app with a saved login, and [answer] as the server.
Future<void> _start(
  WidgetTester tester,
  Future<http.Response> Function(http.Request) answer,
) async {
  tester.platformDispatcher.textScaleFactorTestValue = 0.5;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  FlutterSecureStorage.setMockInitialValues({'access_token': 'saved'});
  dotenv.testLoad(fileInput: 'APP_NAME=test');
  AppConfig.demoLogin = false;
  Get.reset();
  initDependencies();
  await http.runWithClient(() async {
    Get.put(AuthController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pump(SplashPage.duration);
    await tester.pump(const Duration(seconds: 1));
  }, () => MockClient(answer));
}

void main() {
  tearDown(() {
    AppConfig.demoLogin = true;
    Get.reset();
  });

  testWidgets('A saved login opens the home page, not the login page',
      (tester) async {
    await _start(
      tester,
      (_) async => http.Response(
          json.encode({
            'id': '1',
            'name': 'Admin',
            'email': 'a@example.com',
            'role': 'admin',
          }),
          200),
    );
    expect(Get.currentRoute, '/laundry');
    expect(find.byType(LoginPage), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('A login the server refuses is deleted', (tester) async {
    await _start(tester,
        (_) async => http.Response('{"message": "Unauthenticated."}', 401));
    await tester.pumpAndSettle();
    expect(find.byType(LoginPage), findsOneWidget);
    expect(await const CredentialService().getAccessToken(), isNull);
  });

  testWidgets(
      'A server that never answers opens the login page, and the '
      'login stays saved', (tester) async {
    await _start(tester, (_) => Completer<http.Response>().future);
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.byType(LoginPage), findsOneWidget);
    expect(await const CredentialService().getAccessToken(), 'saved');
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });
}
