import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class CreateHolidayUseCase {
  final HolidayRepository _repository;

  CreateHolidayUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.createHoliday(userId, params);
}
