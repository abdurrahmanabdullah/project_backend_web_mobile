import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';

class GetDepartmentsUseCase {
  final DepartmentRepository _repository;

  GetDepartmentsUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(
          String userId, Map<String, dynamic> params) =>
      _repository.getDepartments(userId, params);
}
