import 'package:equatable/equatable.dart';

class WorkoutExercise extends Equatable {
  const WorkoutExercise({
    required this.id,
    required this.exerciseId,
    required this.name,
    required this.sets,
    required this.repRange,
    required this.restSeconds,
    required this.notes,
  });

  final String id;
  final String exerciseId;
  final String name;
  final int sets;
  final String repRange;
  final int restSeconds;
  final String notes;

  @override
  List<Object?> get props => [
        id,
        exerciseId,
        name,
        sets,
        repRange,
        restSeconds,
        notes,
      ];
}

class WorkoutDay extends Equatable {
  const WorkoutDay({
    required this.id,
    required this.name,
    required this.focus,
    required this.estimatedDurationMinutes,
    required this.exercises,
  });

  final String id;
  final String name;
  final String focus;
  final int estimatedDurationMinutes;
  final List<WorkoutExercise> exercises;

  @override
  List<Object?> get props => [
        id,
        name,
        focus,
        estimatedDurationMinutes,
        exercises,
      ];
}

class WorkoutPlan extends Equatable {
  const WorkoutPlan({
    required this.id,
    required this.title,
    required this.description,
    required this.splitLabel,
    required this.estimatedDurationMinutes,
    required this.daysPerWeek,
    required this.days,
  });

  final String id;
  final String title;
  final String description;
  final String splitLabel;
  final int estimatedDurationMinutes;
  final int daysPerWeek;
  final List<WorkoutDay> days;

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        splitLabel,
        estimatedDurationMinutes,
        daysPerWeek,
        days,
      ];
}
