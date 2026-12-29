import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class GetHolidayUseCase {
  final HolidayRepository _repository;

  GetHolidayUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.getHoliday(userId, id);
}
