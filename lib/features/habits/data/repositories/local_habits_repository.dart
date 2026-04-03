import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/habits/data/datasources/habits_local_data_source.dart';
import 'package:gym_app/features/habits/data/models/habit_entry_model.dart';
import 'package:gym_app/features/habits/domain/entities/habit_entry.dart';
import 'package:gym_app/features/habits/domain/repositories/habits_repository.dart';

final habitsRepositoryProvider = Provider<HabitsRepository>(
  (ref) => LocalHabitsRepository(ref.watch(habitsLocalDataSourceProvider)),
);

class LocalHabitsRepository implements HabitsRepository {
  const LocalHabitsRepository(this._localDataSource);

  final HabitsLocalDataSource _localDataSource;

  @override
  Future<Result<List<HabitEntry>>> getEntries() async {
    final entries = await _localDataSource.getEntries();
    return Success(entries.map((entry) => entry.toDomain()).toList());
  }

  @override
  Future<Result<void>> saveEntries(List<HabitEntry> entries) async {
    await _localDataSource.saveEntries(
      entries.map(HabitEntryModel.fromDomain).toList(),
    );
    return const Success(null);
  }
}
