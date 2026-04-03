import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/progress/domain/entities/body_measurement_entry.dart';
import 'package:gym_app/features/progress/domain/entities/weight_entry.dart';

abstract interface class ProgressRepository {
  Future<Result<List<WeightEntry>>> getWeightEntries();
  Future<Result<List<BodyMeasurementEntry>>> getMeasurementEntries();
  Future<Result<void>> addWeightEntry(WeightEntry entry);
  Future<Result<void>> addMeasurementEntry(BodyMeasurementEntry entry);
}
