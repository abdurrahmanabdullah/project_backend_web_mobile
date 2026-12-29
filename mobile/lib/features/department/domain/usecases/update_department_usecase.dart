import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';

class UpdateDepartmentUseCase {
  final DepartmentRepository _repository;

  UpdateDepartmentUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, String id, Map<String, dynamic> params) =>
      _repository.updateDepartment(userId, id, params);
}
