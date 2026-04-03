import 'package:gym_app/features/habits/domain/entities/habit_entry.dart';

class HabitEntryModel {
  const HabitEntryModel({
    required this.date,
    required this.waterLiters,
    required this.waterGoalLiters,
    required this.sleepHours,
    required this.sleepGoalHours,
    required this.workoutCompleted,
    required this.nutritionCompleted,
  });

  final DateTime date;
  final double waterLiters;
  final double waterGoalLiters;
  final double sleepHours;
  final double sleepGoalHours;
  final bool workoutCompleted;
  final bool nutritionCompleted;

  factory HabitEntryModel.fromDomain(HabitEntry entry) {
    return HabitEntryModel(
      date: entry.date,
      waterLiters: entry.waterLiters,
      waterGoalLiters: entry.waterGoalLiters,
      sleepHours: entry.sleepHours,
      sleepGoalHours: entry.sleepGoalHours,
      workoutCompleted: entry.workoutCompleted,
      nutritionCompleted: entry.nutritionCompleted,
    );
  }

  factory HabitEntryModel.fromJson(Map<String, dynamic> json) {
    return HabitEntryModel(
      date: DateTime.parse(json['date'] as String),
      waterLiters: (json['waterLiters'] as num).toDouble(),
      waterGoalLiters: (json['waterGoalLiters'] as num).toDouble(),
      sleepHours: (json['sleepHours'] as num).toDouble(),
      sleepGoalHours: (json['sleepGoalHours'] as num).toDouble(),
      workoutCompleted: json['workoutCompleted'] as bool,
      nutritionCompleted: json['nutritionCompleted'] as bool,
    );
  }

  HabitEntry toDomain() {
    return HabitEntry(
      date: date,
      waterLiters: waterLiters,
      waterGoalLiters: waterGoalLiters,
      sleepHours: sleepHours,
      sleepGoalHours: sleepGoalHours,
      workoutCompleted: workoutCompleted,
      nutritionCompleted: nutritionCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'waterLiters': waterLiters,
      'waterGoalLiters': waterGoalLiters,
      'sleepHours': sleepHours,
      'sleepGoalHours': sleepGoalHours,
      'workoutCompleted': workoutCompleted,
      'nutritionCompleted': nutritionCompleted,
    };
  }
}
