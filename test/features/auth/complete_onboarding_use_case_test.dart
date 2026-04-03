import 'package:flutter_test/flutter_test.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/onboarding/domain/entities/onboarding_profile_draft.dart';
import 'package:gym_app/features/onboarding/domain/usecases/complete_onboarding_use_case.dart';

void main() {
  group('CompleteOnboardingUseCase', () {
    test('applies onboarding decisions to the user profile', () {
      const useCase = CompleteOnboardingUseCase();
      const user = UserProfile(
        id: 'user',
        firstName: 'Carla',
        lastName: 'Melo',
        email: 'carla@example.com',
      );
      const draft = OnboardingProfileDraft(
        sex: BiologicalSex.female,
        primaryGoal: FitnessGoal.strength,
        experienceLevel: ExperienceLevel.intermediate,
        trainingDaysPerWeek: 4,
        workoutDurationMinutes: 75,
        workoutLocation: WorkoutLocation.hybrid,
        availableEquipment: {
          EquipmentType.bodyweight,
          EquipmentType.dumbbells,
        },
        currentWeightKg: 64,
        heightCm: 168,
        physicalRestrictions: 'ombro esquerdo, lombar',
        trainingPreferences: {'Treinos curtos', 'Carga progressiva'},
      );

      final updatedUser = useCase(user: user, draft: draft);

      expect(updatedUser.onboardingCompleted, isTrue);
      expect(updatedUser.primaryGoal, FitnessGoal.strength);
      expect(updatedUser.availableEquipment.length, 2);
      expect(updatedUser.physicalRestrictions, ['ombro esquerdo', 'lombar']);
      expect(updatedUser.trainingPreferences, contains('Carga progressiva'));
    });
  });
}
