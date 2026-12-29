import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';

class GetDepartmentUseCase {
  final DepartmentRepository _repository;

  GetDepartmentUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.getDepartment(userId, id);
}
