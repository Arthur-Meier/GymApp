import 'package:equatable/equatable.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/calculations/domain/entities/calculation_summary.dart';
import 'package:gym_app/features/habits/domain/entities/habit_entry.dart';
import 'package:gym_app/features/progress/domain/entities/weight_entry.dart';
import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';

class DashboardOverview extends Equatable {
  const DashboardOverview({
    required this.user,
    required this.todayWorkout,
    required this.currentWeight,
    required this.weightDelta,
    required this.trainingStreak,
    required this.todayHabits,
    required this.calculationSummary,
    required this.recentWeights,
  });

  final UserProfile user;
  final WorkoutDay? todayWorkout;
  final WeightEntry? currentWeight;
  final double weightDelta;
  final int trainingStreak;
  final HabitEntry todayHabits;
  final CalculationSummary calculationSummary;
  final List<WeightEntry> recentWeights;

  @override
  List<Object?> get props => [
        user,
        todayWorkout,
        currentWeight,
        weightDelta,
        trainingStreak,
        todayHabits,
        calculationSummary,
        recentWeights,
      ];
}
