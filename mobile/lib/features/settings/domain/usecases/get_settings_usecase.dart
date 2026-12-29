import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/settings/domain/repositories/settings_repository.dart';

class GetSettingsUseCase {
  final SettingsRepository _repository;

  GetSettingsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId) =>
      _repository.getSettings(userId);
}
