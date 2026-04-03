import 'package:gym_app/features/workout/domain/entities/workout_session.dart';

class CompletedSetModel {
  const CompletedSetModel({
    required this.index,
    required this.reps,
    required this.weightKg,
    required this.isCompleted,
  });

  final int index;
  final int reps;
  final double weightKg;
  final bool isCompleted;

  factory CompletedSetModel.fromDomain(CompletedSet set) {
    return CompletedSetModel(
      index: set.index,
      reps: set.reps,
      weightKg: set.weightKg,
      isCompleted: set.isCompleted,
    );
  }

  factory CompletedSetModel.fromJson(Map<String, dynamic> json) {
    return CompletedSetModel(
      index: json['index'] as int,
      reps: json['reps'] as int,
      weightKg: (json['weightKg'] as num).toDouble(),
      isCompleted: json['isCompleted'] as bool,
    );
  }

  CompletedSet toDomain() {
    return CompletedSet(
      index: index,
      reps: reps,
      weightKg: weightKg,
      isCompleted: isCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'index': index,
      'reps': reps,
      'weightKg': weightKg,
      'isCompleted': isCompleted,
    };
  }
}

class WorkoutExerciseLogModel {
  const WorkoutExerciseLogModel({
    required this.exerciseId,
    required this.name,
    required this.sets,
  });

  final String exerciseId;
  final String name;
  final List<CompletedSetModel> sets;

  factory WorkoutExerciseLogModel.fromDomain(WorkoutExerciseLog log) {
    return WorkoutExerciseLogModel(
      exerciseId: log.exerciseId,
      name: log.name,
      sets: log.sets.map(CompletedSetModel.fromDomain).toList(),
    );
  }

  factory WorkoutExerciseLogModel.fromJson(Map<String, dynamic> json) {
    return WorkoutExerciseLogModel(
      exerciseId: json['exerciseId'] as String,
      name: json['name'] as String,
      sets: (json['sets'] as List<dynamic>)
          .map((item) => CompletedSetModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  WorkoutExerciseLog toDomain() {
    return WorkoutExerciseLog(
      exerciseId: exerciseId,
      name: name,
      sets: sets.map((item) => item.toDomain()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exerciseId': exerciseId,
      'name': name,
      'sets': sets.map((item) => item.toJson()).toList(),
    };
  }
}

class WorkoutSessionModel {
  const WorkoutSessionModel({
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
  final List<WorkoutExerciseLogModel> exerciseLogs;

  factory WorkoutSessionModel.fromDomain(WorkoutSession session) {
    return WorkoutSessionModel(
      id: session.id,
      planId: session.planId,
      planTitle: session.planTitle,
      dayId: session.dayId,
      dayLabel: session.dayLabel,
      startedAt: session.startedAt,
      endedAt: session.endedAt,
      durationMinutes: session.durationMinutes,
      totalVolumeKg: session.totalVolumeKg,
      exerciseLogs: session.exerciseLogs
          .map(WorkoutExerciseLogModel.fromDomain)
          .toList(),
    );
  }

  factory WorkoutSessionModel.fromJson(Map<String, dynamic> json) {
    return WorkoutSessionModel(
      id: json['id'] as String,
      planId: json['planId'] as String,
      planTitle: json['planTitle'] as String,
      dayId: json['dayId'] as String,
      dayLabel: json['dayLabel'] as String,
      startedAt: DateTime.parse(json['startedAt'] as String),
      endedAt: DateTime.parse(json['endedAt'] as String),
      durationMinutes: json['durationMinutes'] as int,
      totalVolumeKg: (json['totalVolumeKg'] as num).toDouble(),
      exerciseLogs: (json['exerciseLogs'] as List<dynamic>)
          .map((item) => WorkoutExerciseLogModel.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  WorkoutSession toDomain() {
    return WorkoutSession(
      id: id,
      planId: planId,
      planTitle: planTitle,
      dayId: dayId,
      dayLabel: dayLabel,
      startedAt: startedAt,
      endedAt: endedAt,
      durationMinutes: durationMinutes,
      totalVolumeKg: totalVolumeKg,
      exerciseLogs: exerciseLogs.map((item) => item.toDomain()).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'planId': planId,
      'planTitle': planTitle,
      'dayId': dayId,
      'dayLabel': dayLabel,
      'startedAt': startedAt.toIso8601String(),
      'endedAt': endedAt.toIso8601String(),
      'durationMinutes': durationMinutes,
      'totalVolumeKg': totalVolumeKg,
      'exerciseLogs': exerciseLogs.map((item) => item.toJson()).toList(),
    };
  }
}
