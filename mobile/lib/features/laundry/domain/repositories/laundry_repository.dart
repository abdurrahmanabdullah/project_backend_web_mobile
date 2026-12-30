import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_data.dart';

abstract interface class LaundryRepository {
  Future<Either<FailureModel, LaundryData>> getLaundryData();
}
