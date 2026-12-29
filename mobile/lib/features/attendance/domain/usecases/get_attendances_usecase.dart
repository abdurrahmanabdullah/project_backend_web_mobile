import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/attendance/domain/repositories/attendance_repository.dart';

class GetAttendancesUseCase {
  final AttendanceRepository _repository;

  GetAttendancesUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getAttendances(userId, params);
}
