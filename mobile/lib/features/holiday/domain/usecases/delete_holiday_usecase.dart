import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/holiday/domain/repositories/holiday_repository.dart';

class DeleteHolidayUseCase {
  final HolidayRepository _repository;

  DeleteHolidayUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteHoliday(userId, id);
}
