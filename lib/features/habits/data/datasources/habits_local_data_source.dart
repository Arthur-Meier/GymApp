import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/habits/data/models/habit_entry_model.dart';

final habitsLocalDataSourceProvider = Provider<HabitsLocalDataSource>(
  (ref) => HabitsLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class HabitsLocalDataSource {
  const HabitsLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<List<HabitEntryModel>> getEntries() async {
    final raw = _store.getString(AppStorageKeys.habitEntries);
    if (raw == null) {
      await saveEntries(_seedEntries);
      return _seedEntries;
    }

    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => HabitEntryModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveEntries(List<HabitEntryModel> entries) async {
    await _store.setString(
      AppStorageKeys.habitEntries,
      jsonEncode(entries.map((entry) => entry.toJson()).toList()),
    );
  }

  static final _seedEntries = List.generate(7, (index) {
    final date = DateTime.now().subtract(Duration(days: 6 - index));
    return HabitEntryModel(
      date: DateTime(date.year, date.month, date.day),
      waterLiters: index >= 4 ? 3.1 : 2.3,
      waterGoalLiters: 3,
      sleepHours: index.isEven ? 7.8 : 6.9,
      sleepGoalHours: 8,
      workoutCompleted: index == 1 || index == 2 || index == 4 || index == 6,
      nutritionCompleted: index >= 3,
    );
  });
}
