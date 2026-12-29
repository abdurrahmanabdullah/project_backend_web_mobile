import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/department/domain/repositories/department_repository.dart';

class DeleteDepartmentUseCase {
  final DepartmentRepository _repository;

  DeleteDepartmentUseCase(this._repository);

  Future<Either<FailureModel, dynamic>> call(String userId, String id) =>
      _repository.deleteDepartment(userId, id);
}
