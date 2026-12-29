import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';

class GetWorkScheduleUseCase {
  final WorkScheduleRepository _repository;

  GetWorkScheduleUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.getWorkSchedule(userId, id);
}
