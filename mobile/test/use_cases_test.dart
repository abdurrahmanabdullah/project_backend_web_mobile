import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/core/di/injection_container.dart';
import 'package:flutterbase/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_token_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';
import 'package:flutterbase/features/auth/presentation/bloc/auth_controller.dart';
import 'package:flutterbase/flavor/app_config.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final requests = <http.Request>[];
  late http.Response response;

  Future<T> run<T>(Future<T> Function() body) => http.runWithClient(
        body,
        () => MockClient((request) async {
          requests.add(request);
          return response;
        }),
      );

  setUp(() {
    AppConfig.demoLogin = false;
    requests.clear();
    response = http.Response('{"message": "ok"}', 200);
    FlutterSecureStorage.setMockInitialValues({'access_token': 'abc'});
    dotenv.testLoad(fileInput: 'API_BASE_URL=http://api.test/api');
    initDependencies();
  });

  tearDown(Get.reset);

  // Expected request -> use case call.
  final cases = <(String, Future<Either<FailureModel, dynamic>> Function())>[
    ('POST auth/forgot-password', () => sl<ForgotPasswordUseCase>()('a@b.c')),
    (
      'POST auth/reset-password',
      () => sl<ResetPasswordUseCase>()('t', 'a@b.c', 'p')
    ),
    ('POST auth/verify-email', () => sl<VerifyEmailUseCase>()('u1', 't')),
    ('POST auth/register', () => sl<RegisterUseCase>()('n', 'a@b.c', 'p')),
  ];

  for (final (expected, call) in cases) {
    test(expected, () async {
      final result = await run(call);

      expect(result.fold((failure) => failure.message, (_) => null), isNull);
      final request = requests.single;
      expect(
        '${request.method} ${request.url}',
        expected.replaceFirst(' ', ' http://api.test/api/'),
      );
      expect(request.headers['Authorization'], 'Bearer abc');
    });
  }

  test('login stores the session, logout clears it', () async {
    FlutterSecureStorage.setMockInitialValues({});
    response = http.Response(
      json.encode({
        'tokens': {'accessToken': 'new-token', 'refresh_token': 'r'},
        'user': {'id': 'u1', 'name': 'N', 'email': 'a@b.c', 'role': 'admin'},
      }),
      200,
    );

    final user =
        (await run(() => sl<LoginUseCase>()('a@b.c', 'p'))).getOrThrow();

    expect(user.role, 'admin');
    expect((await sl<GetTokenUseCase>()()).getOrThrow(), 'new-token');

    await sl<LogoutUseCase>()();
    expect((await sl<GetTokenUseCase>()()).getOrThrow(), isNull);
  });

  test('an answer that is not JSON gives a readable error', () async {
    response = http.Response('<html>', 502);

    final result = await run(() => sl<GetProfileUseCase>()());

    expect(result.getOrThrow, throwsA(predicate((e) => '$e'.contains('502'))));
  });

  test('a server error surfaces as its plain message', () async {
    response = http.Response('{"message": "Not allowed"}', 403);

    final result = await run(() => sl<GetProfileUseCase>()());

    expect(result, isA<Left>());
    expect(
      result.getOrThrow,
      throwsA(predicate((e) => e.toString() == 'Not allowed')),
    );
  });

  test('the auth controller resolves its use cases', () {
    expect(AuthController.new, returnsNormally);
  });
}
