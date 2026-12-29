import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/attendance/domain/repositories/attendance_repository.dart';

class GetMyAttendancesUseCase {
  final AttendanceRepository _repository;

  GetMyAttendancesUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(Map<String, dynamic> params) =>
      _repository.getMyAttendances(params);
}
