import 'package:equatable/equatable.dart';

class HabitEntry extends Equatable {
  const HabitEntry({
    required this.date,
    this.waterLiters = 0,
    this.waterGoalLiters = 3,
    this.sleepHours = 0,
    this.sleepGoalHours = 8,
    this.workoutCompleted = false,
    this.nutritionCompleted = false,
  });

  final DateTime date;
  final double waterLiters;
  final double waterGoalLiters;
  final double sleepHours;
  final double sleepGoalHours;
  final bool workoutCompleted;
  final bool nutritionCompleted;

  double get adherenceScore {
    var score = 0.0;
    if (waterLiters >= waterGoalLiters) {
      score += 0.34;
    }
    if (sleepHours >= sleepGoalHours) {
      score += 0.33;
    }
    if (workoutCompleted) {
      score += 0.33;
    }
    return score.clamp(0, 1);
  }

  HabitEntry copyWith({
    DateTime? date,
    double? waterLiters,
    double? waterGoalLiters,
    double? sleepHours,
    double? sleepGoalHours,
    bool? workoutCompleted,
    bool? nutritionCompleted,
  }) {
    return HabitEntry(
      date: date ?? this.date,
      waterLiters: waterLiters ?? this.waterLiters,
      waterGoalLiters: waterGoalLiters ?? this.waterGoalLiters,
      sleepHours: sleepHours ?? this.sleepHours,
      sleepGoalHours: sleepGoalHours ?? this.sleepGoalHours,
      workoutCompleted: workoutCompleted ?? this.workoutCompleted,
      nutritionCompleted: nutritionCompleted ?? this.nutritionCompleted,
    );
  }

  @override
  List<Object?> get props => [
        date,
        waterLiters,
        waterGoalLiters,
        sleepHours,
        sleepGoalHours,
        workoutCompleted,
        nutritionCompleted,
      ];
}
