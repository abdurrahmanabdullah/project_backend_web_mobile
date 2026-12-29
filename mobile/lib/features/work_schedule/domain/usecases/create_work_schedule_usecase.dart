import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/work_schedule/domain/repositories/work_schedule_repository.dart';

class CreateWorkScheduleUseCase {
  final WorkScheduleRepository _repository;

  CreateWorkScheduleUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.createWorkSchedule(userId, params);
}
