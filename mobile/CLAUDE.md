# CLAUDE.md — WalPack (Enterprise Delivery Logistics & Trip Management)

Flutter app for drivers and vendors in a logistics/trip-management ERP (login, trip bids, trip
logs/expenses, vehicles, driver management, notifications). Feature-first **Clean Architecture** +
BLoC/Cubit + Injectable DI, backed by a shared API gateway.

---

## 0. Prime directive (read this first)

- **This file governs `erp-walpack-fe-flutter/`.** A CLAUDE.md for a different app ("Flight Ops
  Crew", package `flight_ops_crew`) sits in a parent directory and may also be loaded into context
  as project instructions. **Where they conflict, this file wins.** Notably wrong for this repo if
  it bleeds through: `context.spacing`/`AppSpacingInterface` (doesn't exist here — see §7),
  `extension XModelX on XModel` (we use a `toEntity()` method via `._()` — see §2),
  a second `@Named('vccDio')` Dio (one Dio here — see §5), a `preProd` flavor (three flavors here —
  see §11), `docs/TESTING_STRATEGY.md` / `./scripts/run_tests.sh` (neither exists — see §12), and the
  package name itself (it's `walpack`, not `flight_ops_crew`).
- **When unsure of a pattern, open the named canonical file and copy it. Do not invent.** Every
  section below names one file that IS the source of truth for that layer.
- **Do not add dependencies.** Use only what is in [pubspec.yaml](pubspec.yaml). If a task seems to
  need a new package, stop and ask.
- **Do not run `./create_feature.sh`.** It still exists in the repo root but scaffolds the *wrong*
  architecture: writes to `lib/features/<name>` instead of `lib/features/roles/<bucket>/<name>`,
  emits an `I`-prefixed repository interface, a plain `class XEntity { final String id; }` (not
  freezed), a model that `extends` the entity, and relative imports. None of that matches real code
  in this repo. **Scaffold new features by hand — copy `roles/common/auth/` or
  `roles/driver/trip_log/`** (§2).
- Source of truth for volatile lists lives in the repo, not here: endpoints →
  [api_endpoint.dart](lib/core/network/endpoints/api_endpoint.dart), feature list →
  [lib/features/roles/](lib/features/roles/), versions → [pubspec.yaml](pubspec.yaml).

---

## 1. The one rule that defines the architecture

**Dependency direction points inward. `domain` imports nothing from `data` or `presentation`.**

```
presentation ──▶ domain ◀── data
   (Cubit)      (UseCase,      (Model, DataSource,
                 Entity,        RepositoryImpl)
                 Repo iface)
```

- `domain/` = pure Dart. Entities, repository **interfaces**, use cases. No Flutter, no Dio, no Isar,
  no JSON. Only `freezed_annotation` + `injectable`.
- `data/` = implements domain interfaces. Talks to network/Isar/secure storage. Maps Models →
  Entities.
- `presentation/` = Cubits, pages, widgets. Depends on domain use cases only — **never** calls a
  data source or repository impl directly.

**Imports are absolute — `package:walpack/...`** — for anything crossing a feature or layer
boundary. The one accepted exception: a same-directory sibling file (e.g. a widget importing a
private helper file sitting right next to it) may use a bare relative filename, matching existing
code (`import 'field_style.dart';`). Do **not** write `../../` traversal imports — three legacy
files do this; don't add a fourth.

---

## 2. Feature anatomy — where a feature lives matters

**Path is `lib/features/roles/<bucket>/<feature_name>/`, not `lib/features/<feature_name>/`.**
`<bucket>` is one of:

- `common/` — shared across roles: `auth`, `home`, `notifications`, `profile`, `settings`, `upload`.
- `driver/` — driver-role only: `trip_log`, `trip_history`, `trip_expense`, `running_trip`,
  `vehicle_owner`, `accident`.
- `vendor/` — vendor-role only: `bidding`, `driver_list`, `registration`, `vehicles`.

Pick the bucket by who uses the screen, not by which layer you're touching. When adding to an
existing feature, put the file in the matching bucket/feature — don't create a new top-level
`lib/features/<name>/`.

A feature is `data/ · domain/ · presentation/`. Canonical small feature: `roles/common/auth/`.
Canonical larger/actively-developed feature (comments, expenses, attachments, live indicator):
`roles/driver/trip_log/`.

### domain/entities — freezed, pure
Canonical: [login_result.dart](lib/features/roles/common/auth/domain/entities/login_result.dart)
```dart
@freezed
sealed class LoginResult with _$LoginResult {
  const factory LoginResult({
    @Default(false) bool auth,
    @Default(UserData()) UserData userData,
    @Default(0) int otpLifetime,
  }) = _LoginResult;
}
```
Entities are freezed `sealed class` data classes — **not** the `create_feature.sh` plain
`class XEntity { final String id; }`.

### domain/repositories — interface, returns `Either`
Canonical: [auth_repository.dart](lib/features/roles/common/auth/domain/repositories/auth_repository.dart)
```dart
abstract interface class AuthRepository {
  Future<Either<FailureModel, LoginResult>> login(String phone);
}
```
`abstract interface class`, **no `I` prefix** (one legacy outlier, `IVehicleRepository`, exists —
don't copy it). Every fallible method returns `Future<Either<FailureModel, T>>`.

### domain/usecases — one class, `call()`, `@lazySingleton`
Canonical: [login_usecase.dart](lib/features/roles/common/auth/domain/usecases/login_usecase.dart)
```dart
@lazySingleton
class LoginUseCase {
  final AuthRepository _repository;
  LoginUseCase(this._repository);
  Future<Either<FailureModel, LoginResult>> call(String phone) => _repository.login(phone);
}
```

### data/models — freezed + `@JsonKey` + `fromJson` + `toEntity()` on a private constructor
Canonical: [login_response_model.dart](lib/features/roles/common/auth/data/models/login_response_model.dart)
```dart
@freezed
sealed class LoginResponseModel with _$LoginResponseModel {
  const LoginResponseModel._();   // <- enables the toEntity() method below

  const factory LoginResponseModel({
    @JsonKey(name: 'auth') @Default(false) bool auth,
    @JsonKey(name: 'otp_lifetime') @Default(0) int otpLifetime,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  LoginResult toEntity() => LoginResult(auth: auth, otpLifetime: otpLifetime);
}
```
`toEntity()` is a method on the model itself (via `const XModel._();`), **not** a separate
`extension XModelX on XModel`. `@JsonKey(name: 'apiField')` on every field that isn't already
camelCase-matching.

### data/datasources — Retrofit for remote
Canonical: [auth_remote_data_source.dart](lib/features/roles/common/auth/data/datasources/auth_remote_data_source.dart)
```dart
@RestApi()
@lazySingleton
abstract class AuthRemoteDataSource {
  @factoryMethod
  factory AuthRemoteDataSource(Dio dio) = _AuthRemoteDataSource;
  @POST(ApiEndpoint.login) Future<LoginResponseModel> login(@Body() Map<String, dynamic> body);
}
```
Endpoints come from [api_endpoint.dart](lib/core/network/endpoints/api_endpoint.dart) constants
(path params like `'/…/{tripInfoId}'`). Never inline a URL string.
**Retrofit-generated request paths carry no leading slash** — `AuthInterceptor`'s path checks
(`options.path.contains(ApiEndpoint.uploadFile)`) depend on that; don't add a leading `/` to a new
endpoint constant.

### data/repositories — impl bound to interface via DI
Canonical: [auth_repository_impl.dart](lib/features/roles/common/auth/data/repositories/auth_repository_impl.dart)
```dart
@LazySingleton(as: AuthRepository)   // binds impl to interface — this is how DI resolves it
class AuthRepositoryImpl implements AuthRepository { … }
```
Wrap every remote call in try/catch, map to `FailureModel` (§4). No `part`/mixin split pattern
exists yet in this codebase for oversized repos — if one grows past the LoC limit (the LoC rule below), extract
private helper methods first; only introduce a `part` split if that's not enough, and match the
shape used for cubits with multiple concerns.

### presentation/bloc — Cubit extends `BaseUseCaseCubit`
Canonical base: [base_use_case_cubit.dart](lib/core/base/base_use_case_cubit.dart) ·
example: [login_cubit.dart](lib/features/roles/common/auth/presentation/bloc/login_cubit.dart)
- Most cubits extend `BaseUseCaseCubit<Params, Data>` and implement `callUseCase()` + `empty()`.
  State machine is `UseCasePhase { initial, loading, success, failure }` — reuse it, don't invent a
  parallel enum. Paginated lists extend
  [BasePaginationUseCaseCubit](lib/core/base/base_pagination_use_case_cubit.dart) instead.
- Cubit class is `@injectable`. Type alias pattern: `typedef LoginState = BaseUseCaseState<…>`.
- Folder split in presentation: `pages/` (screens), `widgets/` (dumb pieces), `bloc/` (cubits). Some
  features add `listener/` for `BlocListener` side-effects (snackbars, navigation) — add one if the
  feature needs it, don't force it on simple features.

### DI annotation cheat-sheet
| Layer | Annotation |
|---|---|
| UseCase | `@lazySingleton` |
| Cubit | `@injectable` |
| RepositoryImpl | `@LazySingleton(as: XRepository)` |
| RemoteDataSource | `@RestApi()` + `@lazySingleton` on the class, `@factoryMethod` on the factory ctor |

### File size — target 170 LoC, enforced by a real script
`./smell_code.sh` (option 1) lists every non-generated `lib/` file over the configured limit
(default **170**), repo-wide — not just presentation. Some existing files (e.g.
`trip_log_stop_row.dart` at 258 lines) already exceed it; that's legacy debt, not license to add
more. **New or touched files should stay under 170** — extract helper widgets into a sibling file
(same-directory relative import, §1) or a `part` file when a page/widget grows.

---

## 3. Wiring a new feature end-to-end (checklist)

1. Add the endpoint constant to [api_endpoint.dart](lib/core/network/endpoints/api_endpoint.dart)
   (no leading slash, path params as `{name}`).
2. `domain/entities` (freezed) → `domain/repositories` (interface) → `domain/usecases`.
3. `data/models` (freezed + `@JsonKey` + `toEntity()` via `._()`) → `data/datasources` (Retrofit) →
   `data/repositories` (impl, `try/catch` → `FailureModel`).
4. `presentation/bloc` (Cubit extending the right base) → `presentation/pages` / `widgets`.
5. `dart run build_runner build --delete-conflicting-outputs` (or `./build_runner.sh`).
6. Add a `GoRoute` in the matching
   [route_modules/feature_routes.dart](lib/route/route_modules/feature_routes.dart) entry, following
   the existing shape: `BlocProvider(create: (_) => sl<XCubit>()..call())`, reading `state.extra` for
   passed params/objects.
7. Add any new user-facing strings to **both**
   [lib/l10n/app_en.arb](lib/l10n/app_en.arb) and [lib/l10n/app_bn.arb](lib/l10n/app_bn.arb) — this
   app ships English + Bangla. Read via `context.l10n.yourKey`.

---

## 4. Error handling contract

- Fallible calls return `Either<FailureModel, T>` — a **custom `Either`**
  ([either.dart](lib/core/common/models/either.dart), part of the
  [models.dart](lib/core/common/models/models.dart) barrel), not dartz/fpdart. `Left`=failure,
  `Right`=success. Consume with `.fold((failure) => …, (data) => …)`.
- In repository `catch` blocks, map exceptions with
  `ErrorHandlerUtils.sanitizeErrorMessage(e)` → `Left(FailureModel(code: 'X_ERROR', message: …))`.
  Canonical: [error_handler_utils.dart](lib/core/utils/error_handler_utils.dart) — it prefers a
  server-sent message over a generic one and never leaks a raw exception dump.
- `FailureModel` is freezed with `code` + `message` + optional `data`
  ([failure_model.dart](lib/core/common/models/failure_model.dart)).
- Never let a raw exception escape the data layer into presentation.
- **Token refresh lives in one place.** Access tokens last ~15 min. When a request fails with a
  token rejection (`AuthInterceptor.canRefresh`: 401/403, except a setting-service 403),
  [auth_interceptor.dart](lib/core/network/interceptors/auth_interceptor.dart) asks
  [token_refresher.dart](lib/core/network/interceptors/token_refresher.dart) for a fresh token
  (`AuthRepository.refreshToken()` → `authentication/refreshToken` with a `refresh` header) and
  replays the request **once**. The refresh token rotates on every call, so refreshes are
  single-flight — concurrent 401s share one call. If the server rejects the refresh, or the
  replay gets a 401, `endsSession` (**401 only**, or a 404 on the `auth-user` profile path) →
  `_repository.logout()` → `AuthSessionCubit` unauthenticated. A **403 never logs out** (it is a
  permission gap), and neither does an unreachable refresh (offline, timeout, 502/503/504 →
  `refreshUnreachableCode`): the request just fails. Don't add refresh/retry logic anywhere else
  (datasources, repositories, cubits).

---

## 5. Networking

Canonical DI: [di_module.dart](lib/core/di/di_module.dart) ·
canonical interceptor: [auth_interceptor.dart](lib/core/network/interceptors/auth_interceptor.dart).
- **One `Dio` instance**, base URL `AppConfig.instance.apiBaseUrl`. Multiple backend services
  (walpack, ebazar/ads, cds upload, notification) sit behind one API gateway; routing between them
  is done with a **`service` request header** (`'walpack'` vs `'ebazar'`), not separate Dio
  instances/base URLs. Don't introduce a second Dio for a new backend — set the header instead,
  following the `isAdsPath` / `isCdsUpload` branches in `AuthInterceptor.onRequest`.
- Interceptor order: `AuthInterceptor` → `LogInterceptor` → (non-prod only) `ChuckerDioInterceptor`.
- Timeouts 30s (connect + receive).
- Auth token attach is handled by `AuthInterceptor` — don't attach tokens manually in datasources.
  CDS file uploads are the one exception: they use a separate `access_key`/`application_name` header
  pair when unauthenticated (e.g. vendor registration before login) — see `isCdsUpload` branch.
- **Offline queue**: [request_queue_service.dart](lib/core/network/request_queue_service.dart)
  persists failed/offline requests to Isar (`IsarQueuedRequest`) and retries them on a 30s timer
  plus on reconnect (via `NetworkInfo`). If a new write endpoint needs offline support, enqueue
  through this service rather than building a parallel retry mechanism.

---

## 6. Local storage

- **Isar** (`isar_community`) for structured/offline data. Collections are `@collection` classes
  named `isar_*.dart` with `Id id = Isar.autoIncrement`. Canonical:
  [isar_auth_session.dart](lib/features/roles/common/auth/data/models/isar_auth_session.dart). DB
  setup: [isar_database.dart](lib/core/local_storage/isar_database.dart). Shared collections
  (`isar_cache_entry.dart`, `isar_queued_request.dart`) live in
  [lib/core/local_storage/models/](lib/core/local_storage/models/), not per-feature.
- **flutter_secure_storage** for tokens/credentials
  ([credential_service.dart](lib/core/services/credential_service.dart)). **SharedPreferences** for
  light flags/locale (see `LocaleCubit`).

---

## 7. Theming — no hardcoded colors, text styles, or spacing

### Colors & Text
- All colors come through `AppColorInterface`
  ([app_color_interface.dart](lib/theme/app_color_interface.dart)), split into three mixed-in
  interfaces — base / feature / glass — with light+dark implementations
  (`{light,dark}_colors{,_base,_feature,_glass}.dart`). Text through `AppTextInterface`
  ([app_text_interface.dart](lib/theme/app_text_interface.dart)). Read via context extensions
  ([theme_extensions.dart](lib/theme/theme_extensions.dart)): `context.appColor.someToken`,
  `context.textStyle.someStyle`.
- **Never** write `Color(0xFF…)` / `Colors.red` / raw `TextStyle` in feature widgets. Add a token to
  the color interface(s) + both palettes instead — **use `./add_theme_color.sh`**, which prompts for
  a camelCase name plus light/dark hex and wires it into the right files. `google_fonts` supplies
  typography.

### Spacing & Dimensions
- Spacing comes through `AppSpacingInterface` ([app_spacing_interface.dart](lib/theme/app_spacing_interface.dart))
  with light+dark implementations via `LightSpacingMixin` / `DarkSpacingMixin`
  ([light_spacing.dart](lib/theme/light_spacing.dart) / [dark_spacing.dart](lib/theme/dark_spacing.dart)).
  Read via `context.spacing` (e.g. `context.spacing.sm`, `context.spacing.lg`,
  `context.spacing.borderRadiusMd`).
- **Never** write hardcoded `SizedBox(height: 8)` / `EdgeInsets.all(16)` / `BorderRadius.circular(8)`.
  Use spacing tokens instead:
  - `SizedBox(height: context.spacing.lg)` (lg = 16)
  - `EdgeInsets.all(context.spacing.md)` (md = 12)
  - `EdgeInsets.symmetric(horizontal: context.spacing.sm)` (sm = 8)
  - `BorderRadius.circular(context.spacing.borderRadiusMd)` (borderRadiusMd = 8)
- **Token mapping:** 2→xxs, 4→xs, 6→sp6, 8→sm, 10→sp10, 12→md, 14→sp14, 16→lg, 18→sp18, 20→xl, 24→xxl, 26→sp26, 28→xxxl, 32→spacer32, 40→spacer40, 48→spacer48.
- **Remove `const` before `SizedBox`/`EdgeInsets`/`BorderRadius` that use `context.*` tokens** — `const`
  is incompatible with runtime context accessors and will cause compile errors. (Use `const` only for
  static geometry.)

### Responsive layout
- This app targets phone and tablet. Helpers live under
  [lib/core/common/widgets/layout/](lib/core/common/widgets/layout/); see
  [responsive_theme.dart](lib/theme/responsive_theme.dart) for the `ThemeConfig`/`InheritedWidget`
  that backs `context.appColor`, `context.textStyle`, and `context.spacing`.

---

## 8. Localization

Two locales ship today: **English** ([app_en.arb](lib/l10n/app_en.arb)) and **Bangla**
([app_bn.arb](lib/l10n/app_bn.arb)), config in [l10n.yaml](l10n.yaml), generated class
`AppLocalizations` under [lib/l10n/gen/](lib/l10n/gen/). Access via `context.l10n.yourKey`
([theme_extensions.dart](lib/theme/theme_extensions.dart)) — this is already the dominant pattern
(60+ call sites). Add every new user-facing string to **both** ARB files; `flutter gen-l10n`
regenerates `AppLocalizations` (it also runs automatically on `flutter pub get`/build, since
`pubspec.yaml` sets `generate: true`).

---

## 9. Codegen — the #1 place to not hallucinate

Many files are generated. **Never hand-edit** `*.g.dart`, `*.freezed.dart`, or
`injection_container.config.dart`. Edit the source annotation, then regenerate:

```bash
dart run build_runner build --delete-conflicting-outputs
# or: ./build_runner.sh
```

Regenerate after touching anything annotated with: `@freezed`, `@RestApi`/`@POST`/`@GET` (retrofit),
`@injectable`/`@lazySingleton`/`@module` (injectable), `@collection` (isar), `@JsonSerializable`.
`analysis_options.yaml` excludes generated files (`**/*.g.dart`, `**/*.freezed.dart`,
`lib/l10n/gen/**`) from the analyzer — don't try to "fix" lints in them.

If DI ever fails at runtime with "not registered", the fix is regenerate — not manual edits to the
`.config.dart`.

`isar_community_generator` is pulled from a git fork
(`callumw-k/isar-community`, branch `feat/upgrade_to_source_gen4`) to work around an
`isar_community` + modern `source_gen` incompatibility — don't "fix" this by pointing it back at the
pub version.

---

## 10. Routing (go_router)

Canonical: [routes.dart](lib/route/routes.dart), modules in
[lib/route/route_modules/](lib/route/route_modules/) (`auth_routes.dart`, `shell_routes.dart`,
`feature_routes.dart`).
- Single `createRouter(authSessionCubit)`. Auth is enforced by the **`redirect` guard** keyed on
  `AuthSessionCubit` state — do not scatter auth checks in pages. Add routes to
  `feature_routes.dart` (or the matching module), not one giant file.
- Route builders resolve dependencies via the global `sl` (GetIt), e.g.
  `BlocProvider(create: (_) => sl<XCubit>()..call())` — follow that shape, don't instantiate cubits
  with `XCubit(sl())` inline.
- Passing objects via `state.extra` requires `ExtraCodec` support (already wired in `routes.dart`).
  Navigate with `context.go`/`context.push`.

---

## 11. Flavors & entry points

Canonical: [app_config.dart](lib/flavor/app_config.dart).
- **Three flavors exist in code: `dev · stage · prod`**, each with a `main_*.dart`
  ([lib/flavor/](lib/flavor/)). `AppConfig` is a singleton; read `AppConfig.instance.apiBaseUrl`,
  gate debug-only code with `if (!AppConfig.isProd)` / `AppConfig.isDev` / `AppConfig.isStage`.
- **Known trap**: [build.sh](build.sh) still offers a 4th "PRE-PROD" build option pointing at
  `lib/flavor/main_pre_prod.dart`, which **does not exist** — that option will fail. Don't "fix" this
  by creating a stub entry point unless asked; either add a real `preProd` flavor end-to-end
  (`AppConfig` enum + `main_pre_prod.dart` + Android/iOS flavor config) or leave it alone.
- Run a flavor: `flutter run --flavor dev -t lib/flavor/main_dev.dart`.
- No secrets file / `--dart-define-from-file` setup exists in this repo — config values (e.g. the
  dev API base URL) are baked directly into each `main_*.dart` instead. Don't assume a secrets-file
  setup when wiring new config.

---

## 12. Testing

Real current state (there is no `docs/TESTING_STRATEGY.md` or `run_tests.sh` — don't invent one):
four tests total, ad hoc, not mirrored 1:1 under `test/`:
- [test/user_model_test.dart](test/user_model_test.dart) — parses a captured real API response into
  a model and asserts `toEntity()` output. Good template for a new model test: paste a real response
  body, assert the entity fields.
- [test/ui/](test/ui/) — widget render tests (`auth_home_render_test.dart`,
  `trip_log_card_render_test.dart`), using `mocktail` to fake use cases/datasources and
  `MaterialApp`/`AppLocalizations`/theme wiring so the widget under test renders for real.
- [test/layout/](test/layout/) — `responsive_layout_test.dart`.
- **mocktail** is the mocking library (`class _MockX extends Mock implements X {}`). **`bloc_test` is
  commented out in `pubspec.yaml`** — it conflicts with the `retrofit_generator` analyzer version.
  Don't add it back without resolving that; hand-collect cubit states via `stream.listen` instead.
- Run: `flutter test`.
- Rule going forward: **code you touch gets a test.** Bug fixes get a regression test that fails
  before the fix. Prefer the existing ad hoc style (colocate under `test/ui/`, `test/layout/`, or a
  root-level `test/<thing>_model_test.dart`) over inventing a new `test/features/...` mirror unless
  the user asks for that restructure.

---

## 13. Known traps

- **`./create_feature.sh` emits wrong-architecture code** — see §0. Don't run it; don't resurrect its
  shape (`I…Repository`, plain `Entity` class, `Model extends Entity`, relative imports,
  `lib/features/<name>` instead of `lib/features/roles/<bucket>/<name>`).
- **`build.sh`'s PRE-PROD option is broken** (§11) — targets a non-existent entry point.
- `image_cropper` is pinned `^12.2.1` on purpose — v10+ uses `TOCropViewController` 3, which
  conflicts with `file_picker`'s `DKImagePickerController` (see comment in `pubspec.yaml`). Don't
  bump it without checking that conflict is resolved upstream.
- `isar_community_generator` is a git dependency, not pub — see §9.
- `bloc_test` is intentionally disabled (§12) — don't re-add without checking the retrofit_generator
  conflict first.
- Retrofit endpoint paths must not start with `/` (§2, §5) — the `AuthInterceptor`'s
  `options.path.contains(...)` checks are substring matches against the un-prefixed path.
- `analyze` must stay clean: `flutter analyze`. Lints (`analysis_options.yaml`) add
  `prefer_const_constructors` + `prefer_const_literals_to_create_immutables` on top of
  `flutter_lints` — write `const` aggressively.

---

## 14. Command cheat-sheet

```bash
flutter pub get                                             # deps (+ regenerates l10n)
dart run build_runner build --delete-conflicting-outputs    # regenerate (freezed/retrofit/injectable/isar)
./build_runner.sh                                            # same, as a script
flutter analyze                                              # must be clean before done
flutter test                                                 # run the existing test suite
flutter run --flavor dev -t lib/flavor/main_dev.dart         # run dev flavor
./add_theme_color.sh                                         # interactive — prompts for input; add a new color token (light+dark)
./smell_code.sh                                               # interactive menu — prompts for input; list files over the LoC standard
./build.sh                                                    # interactive — prompts for input; release build (APK/AAB/IPA); avoid the PRE-PROD option, see §11

# non-interactive equivalent of smell_code.sh option 1 (default 170-line threshold):
find lib -type f -name "*.dart" ! -name "*.g.dart" ! -name "*.gen.dart" \
  ! -name "*.freezed.dart" ! -name "*.config.dart" ! -name "*.chopper.dart" \
  ! -name "*.mocks.dart" ! -path "lib/l10n/gen/*" \
  ! -path "lib/core/network/endpoints/api_endpoint.dart" \
  ! -path "lib/route/route_modules/feature_routes.dart" \
  -exec sh -c 'wc -l "$1" | awk "\$1> 170"' _ {} \;
```

**Definition of done for any change:** codegen run if annotations changed → `flutter analyze` clean →
`flutter test` passes → new strings added to both `app_en.arb` and `app_bn.arb` if applicable.

---

## 15. User-guide PDFs ("update docs")

When the user says **"update docs"**, regenerate both Bangla tutorial PDFs (vendor and driver,
separately) by following [docs/tutorials/UPDATE_DOCS.md](docs/tutorials/UPDATE_DOCS.md). A local
UserPromptSubmit hook (`docs/tutorials/hooks/update_docs_hook.sh`, registered in the gitignored
`.claude/settings.local.json`) injects that playbook automatically. Follow it even when the hook isn't installed.
Output: `docs/tutorials/pdf/WALPACK_{VENDOR,DRIVER}_TUTORIAL_v<pubspec version>.pdf`, built by
`python3 docs/tutorials/build.py --record`. Edit `docs/tutorials/src/*.src.html`, never the PDFs.
