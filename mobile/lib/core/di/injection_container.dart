import 'package:get/get.dart';

import 'package:flutterbase/core/services/credential_service.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutterbase/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutterbase/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutterbase/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutterbase/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_profile_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/get_token_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:flutterbase/features/auth/domain/usecases/verify_email_usecase.dart';
import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/data/repositories/laundry_repository_impl.dart';
import 'package:flutterbase/features/laundry/domain/repositories/laundry_repository.dart';
import 'package:flutterbase/features/laundry/domain/usecases/get_laundry_data_usecase.dart';
import 'package:flutterbase/features/laundry/presentation/bloc/laundry_controller.dart';

/// Service locator: `sl<MyClass>()` returns any class registered below.
T sl<T>() => Get.find<T>();

void _lazy<T>(T Function() builder) => Get.lazyPut<T>(builder, fenix: true);

/// Wires data sources -> repositories -> use cases. Call once before `runApp`.
void initDependencies() {
  _lazy(() => const CredentialService());

  _initAuth();
  _initLaundry();
}

void _initAuth() {
  _lazy(() => AuthRemoteDataSource());
  _lazy(() => AuthLocalDataSource(sl()));
  _lazy<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));
  _lazy(() => LoginUseCase(sl()));
  _lazy(() => RegisterUseCase(sl()));
  _lazy(() => ForgotPasswordUseCase(sl()));
  _lazy(() => ResetPasswordUseCase(sl()));
  _lazy(() => VerifyEmailUseCase(sl()));
  _lazy(() => LogoutUseCase(sl()));
  _lazy(() => GetTokenUseCase(sl()));
  _lazy(() => GetProfileUseCase(sl()));
}

void _initLaundry() {
  _lazy(() => LaundryDummyDataSource());
  _lazy<LaundryRepository>(() => LaundryRepositoryImpl(sl()));
  _lazy(() => GetLaundryDataUseCase(sl()));
  // Stays alive, so changes to the sample data survive leaving the pages
  Get.put(LaundryController(sl()), permanent: true);
}
