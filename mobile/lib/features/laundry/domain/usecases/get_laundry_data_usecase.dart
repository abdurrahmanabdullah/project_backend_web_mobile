import 'package:flutterbase/core/common/models/models.dart';
import 'package:flutterbase/features/laundry/domain/entities/laundry_data.dart';
import 'package:flutterbase/features/laundry/domain/repositories/laundry_repository.dart';

class GetLaundryDataUseCase {
  final LaundryRepository _repository;

  GetLaundryDataUseCase(this._repository);

  Future<Either<FailureModel, LaundryData>> call() =>
      _repository.getLaundryData();
}
