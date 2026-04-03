import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/onboarding/domain/entities/onboarding_profile_draft.dart';

class CompleteOnboardingUseCase {
  const CompleteOnboardingUseCase();

  UserProfile call({
    required UserProfile user,
    required OnboardingProfileDraft draft,
  }) {
    final restrictions = draft.physicalRestrictions
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

    return user.copyWith(
      sex: draft.sex,
      primaryGoal: draft.primaryGoal,
      experienceLevel: draft.experienceLevel,
      workoutDaysPerWeek: draft.trainingDaysPerWeek,
      workoutDurationMinutes: draft.workoutDurationMinutes,
      workoutLocation: draft.workoutLocation,
      availableEquipment: draft.availableEquipment.toList(),
      currentWeightKg: draft.currentWeightKg,
      heightCm: draft.heightCm,
      interestedInNutrition: draft.interestedInNutrition,
      interestedInProgress: draft.interestedInProgress,
      notificationsEnabled: draft.notificationsEnabled,
      physicalRestrictions: restrictions,
      trainingPreferences: draft.trainingPreferences.toList(),
      onboardingCompleted: true,
    );
  }
}
