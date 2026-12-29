import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';

class GetWorkSchedulesUseCase {
  final WorkScheduleRepository _repository;

  GetWorkSchedulesUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getWorkSchedules(userId, params);
}
