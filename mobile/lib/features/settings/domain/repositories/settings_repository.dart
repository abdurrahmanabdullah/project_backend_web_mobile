import 'package:flutterbase/core/common/models/models.dart';

abstract interface class SettingsRepository {
  Future<Either<FailureModel, dynamic>> getSettings(String userId);

  Future<Either<FailureModel, dynamic>> saveSettings(
      String userId, Map<String, dynamic> params);
}
