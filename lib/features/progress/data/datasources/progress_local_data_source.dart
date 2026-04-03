import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/progress/data/models/body_measurement_entry_model.dart';
import 'package:gym_app/features/progress/data/models/weight_entry_model.dart';

final progressLocalDataSourceProvider = Provider<ProgressLocalDataSource>(
  (ref) => ProgressLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class ProgressLocalDataSource {
  const ProgressLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<List<WeightEntryModel>> getWeightEntries() async {
    final raw = _store.getString(AppStorageKeys.weightEntries);
    if (raw == null) {
      await saveWeightEntries(_seedWeightEntries);
      return _seedWeightEntries;
    }

    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => WeightEntryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<BodyMeasurementEntryModel>> getMeasurementEntries() async {
    final raw = _store.getString(AppStorageKeys.bodyMeasurements);
    if (raw == null) {
      await saveMeasurementEntries(_seedMeasurementEntries);
      return _seedMeasurementEntries;
    }

    return (jsonDecode(raw) as List<dynamic>).map((item) {
      return BodyMeasurementEntryModel.fromJson(item as Map<String, dynamic>);
    }).toList();
  }

  Future<void> saveWeightEntries(List<WeightEntryModel> entries) async {
    await _store.setString(
      AppStorageKeys.weightEntries,
      jsonEncode(entries.map((entry) => entry.toJson()).toList()),
    );
  }

  Future<void> saveMeasurementEntries(
    List<BodyMeasurementEntryModel> entries,
  ) async {
    await _store.setString(
      AppStorageKeys.bodyMeasurements,
      jsonEncode(entries.map((entry) => entry.toJson()).toList()),
    );
  }

  static final _seedWeightEntries = [
    WeightEntryModel(
      id: 'w-01',
      date: DateTime.now().subtract(const Duration(days: 28)),
      weightKg: 84.3,
    ),
    WeightEntryModel(
      id: 'w-02',
      date: DateTime.now().subtract(const Duration(days: 21)),
      weightKg: 83.7,
    ),
    WeightEntryModel(
      id: 'w-03',
      date: DateTime.now().subtract(const Duration(days: 14)),
      weightKg: 83.1,
    ),
    WeightEntryModel(
      id: 'w-04',
      date: DateTime.now().subtract(const Duration(days: 7)),
      weightKg: 82.8,
    ),
    WeightEntryModel(
      id: 'w-05',
      date: DateTime.now(),
      weightKg: 82.4,
    ),
  ];

  static final _seedMeasurementEntries = [
    BodyMeasurementEntryModel(
      id: 'm-01',
      date: DateTime.now().subtract(const Duration(days: 28)),
      waistCm: 86,
      chestCm: 104,
      hipsCm: 98,
      bodyFatPercentage: 18.6,
    ),
    BodyMeasurementEntryModel(
      id: 'm-02',
      date: DateTime.now().subtract(const Duration(days: 14)),
      waistCm: 84.8,
      chestCm: 104.5,
      hipsCm: 97.4,
      bodyFatPercentage: 18.0,
    ),
    BodyMeasurementEntryModel(
      id: 'm-03',
      date: DateTime.now(),
      waistCm: 83.9,
      chestCm: 105.2,
      hipsCm: 96.8,
      bodyFatPercentage: 17.5,
    ),
  ];
}
