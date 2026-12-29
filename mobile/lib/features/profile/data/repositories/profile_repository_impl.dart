import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/profile/data/datasources/user_profile_remote_data_source.dart';
import 'package:flutterbase/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final UserProfileRemoteDataSource _userProfileRemoteDataSource;

  ProfileRepositoryImpl(
    this._userProfileRemoteDataSource,
  );

  @override
  Future<Either<FailureModel, dynamic>> getUserProfile() => guard(
      'GET_USER_PROFILE_ERROR', () => _userProfileRemoteDataSource.index());

  @override
  Future<Either<FailureModel, dynamic>> updateUserProfile(
          Map<String, dynamic> params) =>
      guard('UPDATE_USER_PROFILE_ERROR',
          () => _userProfileRemoteDataSource.updateProfile(params));
}
