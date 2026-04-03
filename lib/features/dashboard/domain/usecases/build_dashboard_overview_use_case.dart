import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/calculations/domain/usecases/build_calculation_summary_use_case.dart';
import 'package:gym_app/features/dashboard/domain/entities/dashboard_overview.dart';
import 'package:gym_app/features/habits/presentation/controllers/habits_controller.dart';
import 'package:gym_app/features/progress/presentation/controllers/progress_controller.dart';
import 'package:gym_app/features/workout/presentation/controllers/workouts_controller.dart';

final dashboardOverviewProvider = Provider<DashboardOverview?>((ref) {
  final session = ref.watch(sessionControllerProvider);
  final user = session.user;
  if (user == null) {
    return null;
  }

  final workouts = ref.watch(workoutsControllerProvider);
  final progress = ref.watch(progressControllerProvider);
  final habits = ref.watch(habitsControllerProvider);
  final calculationSummary = ref.watch(calculationSummaryProvider);

  if (calculationSummary == null) {
    return null;
  }

  return DashboardOverview(
    user: user,
    todayWorkout: workouts.todayWorkout,
    currentWeight: progress.latestWeight,
    weightDelta: progress.weightDelta,
    trainingStreak: workouts.trainingStreak,
    todayHabits: habits.today,
    calculationSummary: calculationSummary,
    recentWeights: progress.weightEntries,
  );
});
