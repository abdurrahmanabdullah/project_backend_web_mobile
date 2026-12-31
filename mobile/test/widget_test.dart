import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/app.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/features/auth/presentation/pages/login_page.dart';
import 'package:flutterbase/features/auth/presentation/pages/splash_page.dart';
import 'package:flutterbase/theme/bloc/theme_controller.dart';
import 'package:get/get.dart';

void main() {
  testWidgets('App starts on the login page when there is no session',
      (tester) async {
    // The test font is far wider than a real one; shrink it so rows fit.
    tester.platformDispatcher.textScaleFactorTestValue = 0.5;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    FlutterSecureStorage.setMockInitialValues({});
    dotenv.testLoad(fileInput: 'APP_NAME=test');
    initDependencies();
    Get.put(AuthController(), permanent: true);
    Get.put(ThemeController(), permanent: true);

    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashPage), findsOneWidget);
    await tester.pump(SplashPage.duration);
    await tester.pumpAndSettle();
    expect(find.byType(SplashPage), findsNothing);

    expect(find.byType(LoginPage), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));

    bool passwordHidden() => tester
        .widgetList<EditableText>(find.byType(EditableText))
        .last
        .obscureText;
    expect(passwordHidden(), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(passwordHidden(), isFalse);

    // Crashed with "No Overlay widget found" before GetX 4.7.3
    Get.snackbar('Error', 'Invalid email or password');
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(tester.takeException(), isNull);
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // Any email and password work while the pages use sample data
    await tester.enterText(find.byType(TextFormField).first, 'any@one.com');
    await tester.enterText(find.byType(TextFormField).last, 'x');
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(Get.currentRoute, '/laundry');
    expect(Get.find<AuthController>().user.value?.email, 'any@one.com');
    await tester.pumpAndSettle(const Duration(seconds: 5));

    // The next start opens Laundry without asking again
    final saved = await sl<GetProfileUseCase>()();
    expect(saved.getOrThrow().email, 'any@one.com');
  });
}
