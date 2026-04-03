import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';
import 'package:gym_app/features/workout/domain/entities/workout_session.dart';

abstract interface class WorkoutRepository {
  Future<Result<List<WorkoutPlan>>> getPlans();
  Future<Result<WorkoutPlan?>> getPlanById(String id);
  Future<Result<WorkoutDay?>> getTodayWorkout();
  Future<Result<List<WorkoutSession>>> getHistory();
  Future<Result<void>> saveSession(WorkoutSession session);
}
