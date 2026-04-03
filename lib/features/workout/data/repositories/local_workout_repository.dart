import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/workout/data/datasources/workout_local_data_source.dart';
import 'package:gym_app/features/workout/data/models/workout_session_model.dart';
import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';
import 'package:gym_app/features/workout/domain/entities/workout_session.dart';
import 'package:gym_app/features/workout/domain/repositories/workout_repository.dart';

final workoutRepositoryProvider = Provider<WorkoutRepository>(
  (ref) => LocalWorkoutRepository(ref.watch(workoutLocalDataSourceProvider)),
);

class LocalWorkoutRepository implements WorkoutRepository {
  const LocalWorkoutRepository(this._localDataSource);

  final WorkoutLocalDataSource _localDataSource;

  @override
  Future<Result<List<WorkoutSession>>> getHistory() async {
    final history = await _localDataSource.getHistory();
    return Success(history.map((item) => item.toDomain()).toList());
  }

  @override
  Future<Result<WorkoutPlan?>> getPlanById(String id) async {
    final plans = await _localDataSource.getPlans();
    final plan = plans.where((item) => item.id == id).firstOrNull?.toDomain();
    return Success(plan);
  }

  @override
  Future<Result<List<WorkoutPlan>>> getPlans() async {
    final plans = await _localDataSource.getPlans();
    return Success(plans.map((item) => item.toDomain()).toList());
  }

  @override
  Future<Result<WorkoutDay?>> getTodayWorkout() async {
    final plans = await _localDataSource.getPlans();
    if (plans.isEmpty) {
      return const Success(null);
    }

    final plan = plans.first.toDomain();
    final dayIndex = (DateTime.now().weekday - 1) % plan.days.length;
    return Success(plan.days[dayIndex]);
  }

  @override
  Future<Result<void>> saveSession(WorkoutSession session) async {
    final history = await _localDataSource.getHistory();
    history.add(WorkoutSessionModel.fromDomain(session));
    await _localDataSource.saveHistory(history);
    return const Success(null);
  }
}
