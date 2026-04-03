import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/errors/app_failure.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/presentation/controllers/session_controller.dart';
import 'package:gym_app/features/onboarding/domain/entities/onboarding_profile_draft.dart';
import 'package:gym_app/features/onboarding/domain/usecases/complete_onboarding_use_case.dart';

final onboardingControllerProvider =
    NotifierProvider<OnboardingController, OnboardingState>(
  OnboardingController.new,
);

class OnboardingState extends Equatable {
  const OnboardingState({
    required this.draft,
    this.currentStep = 0,
    this.isSubmitting = false,
  });

  final OnboardingProfileDraft draft;
  final int currentStep;
  final bool isSubmitting;

  static const totalSteps = 4;

  bool get isLastStep => currentStep == totalSteps - 1;

  OnboardingState copyWith({
    OnboardingProfileDraft? draft,
    int? currentStep,
    bool? isSubmitting,
  }) {
    return OnboardingState(
      draft: draft ?? this.draft,
      currentStep: currentStep ?? this.currentStep,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [draft, currentStep, isSubmitting];
}

class OnboardingController extends Notifier<OnboardingState> {
  @override
  OnboardingState build() {
    final session = ref.read(sessionControllerProvider);
    final user = session.user;

    return OnboardingState(
      draft: user == null
          ? const OnboardingProfileDraft()
          : OnboardingProfileDraft.fromUser(user),
    );
  }

  final _completeOnboardingUseCase = const CompleteOnboardingUseCase();

  void nextStep() {
    if (state.currentStep >= OnboardingState.totalSteps - 1) {
      return;
    }

    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void previousStep() {
    if (state.currentStep == 0) {
      return;
    }

    state = state.copyWith(currentStep: state.currentStep - 1);
  }

  void updateGoal(FitnessGoal goal) {
    state = state.copyWith(
      draft: state.draft.copyWith(primaryGoal: goal),
    );
  }

  void updateExperience(ExperienceLevel level) {
    state = state.copyWith(
      draft: state.draft.copyWith(experienceLevel: level),
    );
  }

  void updateTrainingDays(int value) {
    state = state.copyWith(
      draft: state.draft.copyWith(trainingDaysPerWeek: value),
    );
  }

  void updateWorkoutDuration(int value) {
    state = state.copyWith(
      draft: state.draft.copyWith(workoutDurationMinutes: value),
    );
  }

  void updateWorkoutLocation(WorkoutLocation value) {
    state = state.copyWith(
      draft: state.draft.copyWith(workoutLocation: value),
    );
  }

  void toggleEquipment(EquipmentType value) {
    final equipment = {...state.draft.availableEquipment};
    if (equipment.contains(value)) {
      equipment.remove(value);
    } else {
      equipment.add(value);
    }

    state = state.copyWith(
      draft: state.draft.copyWith(availableEquipment: equipment),
    );
  }

  void updateWeight(double value) {
    state = state.copyWith(
      draft: state.draft.copyWith(currentWeightKg: value),
    );
  }

  void updateHeight(double value) {
    state = state.copyWith(
      draft: state.draft.copyWith(heightCm: value),
    );
  }

  void updateSex(BiologicalSex value) {
    state = state.copyWith(
      draft: state.draft.copyWith(sex: value),
    );
  }

  void toggleNutritionInterest(bool value) {
    state = state.copyWith(
      draft: state.draft.copyWith(interestedInNutrition: value),
    );
  }

  void toggleProgressInterest(bool value) {
    state = state.copyWith(
      draft: state.draft.copyWith(interestedInProgress: value),
    );
  }

  void toggleNotifications(bool value) {
    state = state.copyWith(
      draft: state.draft.copyWith(notificationsEnabled: value),
    );
  }

  void updateRestrictions(String value) {
    state = state.copyWith(
      draft: state.draft.copyWith(physicalRestrictions: value),
    );
  }

  void togglePreference(String value) {
    final preferences = {...state.draft.trainingPreferences};
    if (preferences.contains(value)) {
      preferences.remove(value);
    } else {
      preferences.add(value);
    }

    state = state.copyWith(
      draft: state.draft.copyWith(trainingPreferences: preferences),
    );
  }

  Future<AppFailure?> submit() async {
    final session = ref.read(sessionControllerProvider);
    final user = session.user;

    if (user == null) {
      return AppFailure.unauthorized();
    }

    state = state.copyWith(isSubmitting: true);

    final updatedUser = _completeOnboardingUseCase(
      user: user,
      draft: state.draft,
    );

    final failure = await ref
        .read(sessionControllerProvider.notifier)
        .updateProfile(updatedUser);

    state = state.copyWith(isSubmitting: false);
    return failure;
  }
}
