import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';

class UpdateWorkScheduleUseCase {
  final WorkScheduleRepository _repository;

  UpdateWorkScheduleUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, String id, Map<String, dynamic> params) =>
      _repository.updateWorkSchedule(userId, id, params);
}
