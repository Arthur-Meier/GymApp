import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/progress/data/datasources/progress_local_data_source.dart';
import 'package:gym_app/features/progress/data/models/body_measurement_entry_model.dart';
import 'package:gym_app/features/progress/data/models/weight_entry_model.dart';
import 'package:gym_app/features/progress/domain/entities/body_measurement_entry.dart';
import 'package:gym_app/features/progress/domain/entities/weight_entry.dart';
import 'package:gym_app/features/progress/domain/repositories/progress_repository.dart';

final progressRepositoryProvider = Provider<ProgressRepository>(
  (ref) => LocalProgressRepository(ref.watch(progressLocalDataSourceProvider)),
);

class LocalProgressRepository implements ProgressRepository {
  const LocalProgressRepository(this._localDataSource);

  final ProgressLocalDataSource _localDataSource;

  @override
  Future<Result<void>> addMeasurementEntry(BodyMeasurementEntry entry) async {
    final entries = await _localDataSource.getMeasurementEntries();
    entries.add(BodyMeasurementEntryModel.fromDomain(entry));
    await _localDataSource.saveMeasurementEntries(entries);
    return const Success(null);
  }

  @override
  Future<Result<void>> addWeightEntry(WeightEntry entry) async {
    final entries = await _localDataSource.getWeightEntries();
    entries.add(WeightEntryModel.fromDomain(entry));
    await _localDataSource.saveWeightEntries(entries);
    return const Success(null);
  }

  @override
  Future<Result<List<BodyMeasurementEntry>>> getMeasurementEntries() async {
    final entries = await _localDataSource.getMeasurementEntries();
    return Success(entries.map((entry) => entry.toDomain()).toList());
  }

  @override
  Future<Result<List<WeightEntry>>> getWeightEntries() async {
    final entries = await _localDataSource.getWeightEntries();
    return Success(entries.map((entry) => entry.toDomain()).toList());
  }
}
