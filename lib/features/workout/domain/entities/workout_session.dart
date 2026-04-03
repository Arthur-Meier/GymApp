import 'package:equatable/equatable.dart';

class CompletedSet extends Equatable {
  const CompletedSet({
    required this.index,
    required this.reps,
    required this.weightKg,
    required this.isCompleted,
  });

  final int index;
  final int reps;
  final double weightKg;
  final bool isCompleted;

  @override
  List<Object?> get props => [index, reps, weightKg, isCompleted];
}

class WorkoutExerciseLog extends Equatable {
  const WorkoutExerciseLog({
    required this.exerciseId,
    required this.name,
    required this.sets,
  });

  final String exerciseId;
  final String name;
  final List<CompletedSet> sets;

  @override
  List<Object?> get props => [exerciseId, name, sets];
}

class WorkoutSession extends Equatable {
  const WorkoutSession({
    required this.id,
    required this.planId,
    required this.planTitle,
    required this.dayId,
    required this.dayLabel,
    required this.startedAt,
    required this.endedAt,
    required this.durationMinutes,
    required this.totalVolumeKg,
    required this.exerciseLogs,
  });

  final String id;
  final String planId;
  final String planTitle;
  final String dayId;
  final String dayLabel;
  final DateTime startedAt;
  final DateTime endedAt;
  final int durationMinutes;
  final double totalVolumeKg;
  final List<WorkoutExerciseLog> exerciseLogs;

  @override
  List<Object?> get props => [
        id,
        planId,
        planTitle,
        dayId,
        dayLabel,
        startedAt,
        endedAt,
        durationMinutes,
        totalVolumeKg,
        exerciseLogs,
      ];
}
