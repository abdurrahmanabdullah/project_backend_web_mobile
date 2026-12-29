import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/attendance/domain/repositories/attendance_repository.dart';

class DeleteAttendanceUseCase {
  final AttendanceRepository _repository;

  DeleteAttendanceUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteAttendance(userId, id);
}
