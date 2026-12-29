import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/user/data/datasources/admin_user_remote_data_source.dart';
import 'package:flutterbase/features/user/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final AdminUserRemoteDataSource _adminUserRemoteDataSource;

  UserRepositoryImpl(
    this._adminUserRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getUsers(
          String userId, Map<String, dynamic> params) =>
      guard('GET_USERS_ERROR',
          () => _adminUserRemoteDataSource.index(userId, params));

  @override
  Future<Either<FailureModel, dynamic>> deleteUser(String userId, String id) =>
      guard('DELETE_USER_ERROR',
          () => _adminUserRemoteDataSource.delete(userId, id));
}
