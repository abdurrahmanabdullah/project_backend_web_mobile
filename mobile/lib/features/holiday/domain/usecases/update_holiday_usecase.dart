import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class UpdateHolidayUseCase {
  final HolidayRepository _repository;

  UpdateHolidayUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, String id, Map<String, dynamic> params) =>
      _repository.updateHoliday(userId, id, params);
}
