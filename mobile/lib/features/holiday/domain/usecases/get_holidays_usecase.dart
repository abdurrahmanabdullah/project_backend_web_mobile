import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class GetHolidaysUseCase {
  final HolidayRepository _repository;

  GetHolidaysUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getHolidays(userId, params);
}
