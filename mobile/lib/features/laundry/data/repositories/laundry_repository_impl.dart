import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/laundry/data/datasources/laundry_dummy_data_source.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_data.dart';
import 'package:flutterbase/features/laundry/domain/repositories/laundry_repository.dart';

class LaundryRepositoryImpl implements LaundryRepository {
  final LaundryDummyDataSource _laundryDummyDataSource;

  LaundryRepositoryImpl(this._laundryDummyDataSource);

  @override
  Future<Either<FailureModel, LaundryData>> getLaundryData() =>
      guard('GET_LAUNDRY_DATA_ERROR', () => _laundryDummyDataSource.index());
}
