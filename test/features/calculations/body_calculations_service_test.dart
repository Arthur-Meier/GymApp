import 'package:flutter_test/flutter_test.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/calculations/domain/services/body_calculations_service.dart';

void main() {
  group('BodyCalculationsService', () {
    test('builds a consistent summary for hypertrophy users', () {
      const service = BodyCalculationsService();
      final user = UserProfile(
        id: 'u1',
        firstName: 'Lucas',
        lastName: 'Rocha',
        email: 'lucas@example.com',
        sex: BiologicalSex.male,
        heightCm: 178,
        currentWeightKg: 82,
        primaryGoal: FitnessGoal.hypertrophy,
        workoutDaysPerWeek: 5,
      );

      final summary = service.buildSummary(user);

      expect(summary.bodyMassIndex, closeTo(25.9, 0.2));
      expect(summary.basalMetabolicRate, greaterThan(1750));
      expect(summary.calorieTarget, greaterThan(summary.totalDailyEnergyExpenditure));
      expect(summary.proteinGrams, closeTo(164, 0.5));
      expect(summary.waterLiters, greaterThan(3.5));
    });
  });
}
