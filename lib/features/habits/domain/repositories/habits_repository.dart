import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/habits/domain/entities/habit_entry.dart';

abstract interface class HabitsRepository {
  Future<Result<List<HabitEntry>>> getEntries();
  Future<Result<void>> saveEntries(List<HabitEntry> entries);
}
