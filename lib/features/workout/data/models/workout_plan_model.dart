import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';

class WorkoutExerciseModel {
  const WorkoutExerciseModel({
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

  factory WorkoutExerciseModel.fromDomain(WorkoutExercise exercise) {
    return WorkoutExerciseModel(
      id: exercise.id,
      exerciseId: exercise.exerciseId,
      name: exercise.name,
      sets: exercise.sets,
      repRange: exercise.repRange,
      restSeconds: exercise.restSeconds,
      notes: exercise.notes,
    );
  }

  factory WorkoutExerciseModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseModel(
      id: json['id'] as String,
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      sets: json['sets'] as int,
      repRange: json['repRange'] as String,
      restSeconds: json['restSeconds'] as int,
      notes: json['notes'] as String,
    );
  }

  WorkoutExercise toDomain() {
    return WorkoutExercise(
      id: id,
      exerciseId: exerciseId,
      name: name,
      sets: sets,
      repRange: repRange,
      restSeconds: restSeconds,
      notes: notes,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'exerciseId': exerciseId,
      'name': name,
      'sets': sets,
      'repRange': repRange,
      'restSeconds': restSeconds,
      'notes': notes,
    };
  }
}

class WorkoutDayModel {
  const WorkoutDayModel({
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
  final List<WorkoutExerciseModel> exercises;

  factory WorkoutDayModel.fromDomain(WorkoutDay day) {
    return WorkoutDayModel(
      id: day.id,
      name: day.name,
      focus: day.focus,
      estimatedDurationMinutes: day.estimatedDurationMinutes,
      exercises: day.exercises.map(WorkoutExerciseModel.fromDomain).toList(),
    );
  }

  factory WorkoutDayModel.fromJson(Map<String, dynamic> json) {
    return WorkoutDayModel(
      id: json['id'] as String,
      name: json['name'] as String,
      focus: json['focus'] as String,
      estimatedDurationMinutes: json['estimatedDurationMinutes'] as int,
      exercises: (json['exercises'] as List<dynamic>)
          .map((item) => WorkoutExerciseModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  WorkoutDay toDomain() {
    return WorkoutDay(
      id: id,
      name: name,
      focus: focus,
      estimatedDurationMinutes: estimatedDurationMinutes,
      exercises: exercises.map((item) => item.toDomain()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'focus': focus,
      'estimatedDurationMinutes': estimatedDurationMinutes,
      'exercises': exercises.map((item) => item.toJson()).toList(),
    };
  }
}

class WorkoutPlanModel {
  const WorkoutPlanModel({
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
  final List<WorkoutDayModel> days;

  factory WorkoutPlanModel.fromDomain(WorkoutPlan plan) {
    return WorkoutPlanModel(
      id: plan.id,
      title: plan.title,
      description: plan.description,
      splitLabel: plan.splitLabel,
      estimatedDurationMinutes: plan.estimatedDurationMinutes,
      daysPerWeek: plan.daysPerWeek,
      days: plan.days.map(WorkoutDayModel.fromDomain).toList(),
    );
  }

  factory WorkoutPlanModel.fromJson(Map<String, dynamic> json) {
    return WorkoutPlanModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      splitLabel: json['splitLabel'] as String,
      estimatedDurationMinutes: json['estimatedDurationMinutes'] as int,
      daysPerWeek: json['daysPerWeek'] as int,
      days: (json['days'] as List<dynamic>)
          .map((item) => WorkoutDayModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  WorkoutPlan toDomain() {
    return WorkoutPlan(
      id: id,
      title: title,
      description: description,
      splitLabel: splitLabel,
      estimatedDurationMinutes: estimatedDurationMinutes,
      daysPerWeek: daysPerWeek,
      days: days.map((item) => item.toDomain()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'splitLabel': splitLabel,
      'estimatedDurationMinutes': estimatedDurationMinutes,
      'daysPerWeek': daysPerWeek,
      'days': days.map((item) => item.toJson()).toList(),
    };
  }
}
