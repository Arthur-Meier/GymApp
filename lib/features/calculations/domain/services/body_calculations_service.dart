import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/calculations/domain/entities/calculation_summary.dart';

class BodyCalculationsService {
  const BodyCalculationsService();

  CalculationSummary buildSummary(UserProfile user) {
    final heightMeters = user.heightCm / 100;
    final bmi = user.currentWeightKg / (heightMeters * heightMeters);
    final age = user.birthDate == null ? 28 : _calculateAge(user.birthDate!);
    final bmr = _calculateBmr(user: user, age: age);
    final activityFactor = _activityFactor(user.workoutDaysPerWeek);
    final tdee = bmr * activityFactor;
    final calorieTarget = _calorieTarget(
      goal: user.primaryGoal,
      tdee: tdee,
    );
    final proteinPerKg = switch (user.primaryGoal) {
      FitnessGoal.fatLoss => 2.2,
      FitnessGoal.hypertrophy => 2.0,
      FitnessGoal.strength => 1.9,
      _ => 1.7,
    };
    final fatPerKg = switch (user.primaryGoal) {
      FitnessGoal.fatLoss => 0.8,
      FitnessGoal.hypertrophy => 0.9,
      FitnessGoal.strength => 0.85,
      _ => 0.8,
    };

    final proteinGrams = user.currentWeightKg * proteinPerKg;
    final fatGrams = user.currentWeightKg * fatPerKg;
    final carbsCalories = calorieTarget - (proteinGrams * 4) - (fatGrams * 9);
    final carbohydrateGrams = carbsCalories / 4;
    final waterLiters =
        (user.currentWeightKg * 0.035) + (user.workoutDaysPerWeek * 0.2);

    return CalculationSummary(
      bodyMassIndex: bmi,
      basalMetabolicRate: bmr,
      totalDailyEnergyExpenditure: tdee,
      calorieTarget: calorieTarget,
      waterLiters: waterLiters,
      proteinGrams: proteinGrams,
      carbohydrateGrams: carbohydrateGrams,
      fatGrams: fatGrams,
    );
  }

  int _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    var age = now.year - birthDate.year;
    final hasHadBirthday = now.month > birthDate.month ||
        (now.month == birthDate.month && now.day >= birthDate.day);
    if (!hasHadBirthday) {
      age -= 1;
    }
    return age;
  }

  double _calculateBmr({
    required UserProfile user,
    required int age,
  }) {
    final base =
        (10 * user.currentWeightKg) + (6.25 * user.heightCm) - (5 * age);

    return switch (user.sex) {
      BiologicalSex.female => base - 161,
      BiologicalSex.male => base + 5,
      _ => base - 78,
    };
  }

  double _activityFactor(int workoutDaysPerWeek) {
    return switch (workoutDaysPerWeek) {
      <= 2 => 1.35,
      3 || 4 => 1.55,
      5 || 6 => 1.72,
      _ => 1.9,
    };
  }

  double _calorieTarget({
    required FitnessGoal goal,
    required double tdee,
  }) {
    return switch (goal) {
      FitnessGoal.fatLoss => tdee - 350,
      FitnessGoal.hypertrophy => tdee + 250,
      FitnessGoal.strength => tdee + 150,
      FitnessGoal.endurance => tdee + 100,
      FitnessGoal.sportsPerformance => tdee + 300,
      FitnessGoal.health => tdee,
    };
  }
}
