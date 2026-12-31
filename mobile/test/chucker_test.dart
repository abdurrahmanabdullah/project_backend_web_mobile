import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/app.dart';
import 'package:flutterbase/core/common/widgets/chucker_overlay.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:flutterbase/features/auth/presentation/pages/splash_page.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  Future<void> openApp(WidgetTester tester, Flavor flavor,
      {bool showChucker = true}) async {
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    addTearDown(() => AppConfig.flavor = Flavor.prod);
    AppConfig.flavor = flavor;
    addTearDown(() => AppConfig.showChucker = false);
    AppConfig.showChucker = showChucker;
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferences.setMockInitialValues({});
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://api.test/api');
    Get.reset();
    initDependencies();
    Get.put(AuthController(), permanent: true);
    Get.put(ThemeController(), permanent: true);
    await tester.pumpWidget(const MyApp());
    await tester.pump(SplashPage.duration);
    await tester.pumpAndSettle();
    await tester.runAsync(
      () => http.runWithClient(
        () => sl<GetProfileUseCase>()(),
        () => MockClient((_) async => http.Response('{"id": "1"}', 200)),
      ),
    );
    await tester.pump();
  }

  Future<String> recorded() async =>
      (await SharedPreferences.getInstance()).getString('api_responses') ?? '';

  testWidgets('dev records requests and can open Chucker', (tester) async {
    await openApp(tester, Flavor.dev);
    expect(await recorded(), contains('/api/auth/profile'));

    await tester.pumpAndSettle(const Duration(seconds: 1));
    await tester.tap(find.byIcon(Icons.wifi_find));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('chucker_material_app')), findsOneWidget);
    expect(find.byIcon(Icons.wifi_find), findsNothing);

    ChuckerFlutter.navigatorKey.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.wifi_find), findsOneWidget);
    // Messages and page changes still use the same navigator
    expect(Get.key, ChuckerFlutter.navigatorKey);
    await tester.pumpAndSettle(const Duration(seconds: 5));
  });

  testWidgets('prod records nothing and shows no button', (tester) async {
    await openApp(tester, Flavor.prod);

    expect(await recorded(), isEmpty);
    expect(find.byType(ChuckerOverlay), findsNothing);
  });

  testWidgets('dev shows no button while Chucker is turned off',
      (tester) async {
    await openApp(tester, Flavor.dev, showChucker: false);
    expect(await recorded(), isEmpty);
    expect(find.byIcon(Icons.wifi_find), findsNothing);
  });
}
