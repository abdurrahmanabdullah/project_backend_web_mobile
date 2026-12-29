import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/settings/data/datasources/admin_settings_remote_data_source.dart';
import 'package:flutterbase/features/settings/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final AdminSettingsRemoteDataSource _adminSettingsRemoteDataSource;

  SettingsRepositoryImpl(
    this._adminSettingsRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getSettings(String userId) => guard(
      'GET_SETTINGS_ERROR', () => _adminSettingsRemoteDataSource.index(userId));

  @override
  Future<Either<FailureModel, dynamic>> saveSettings(
          String userId, Map<String, dynamic> params) =>
      guard('SAVE_SETTINGS_ERROR',
          () => _adminSettingsRemoteDataSource.store(userId, params));
}
