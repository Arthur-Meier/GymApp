import 'package:equatable/equatable.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';

class OnboardingProfileDraft extends Equatable {
  const OnboardingProfileDraft({
    this.sex = BiologicalSex.preferNotToSay,
    this.primaryGoal = FitnessGoal.health,
    this.experienceLevel = ExperienceLevel.beginner,
    this.trainingDaysPerWeek = 3,
    this.workoutDurationMinutes = 60,
    this.workoutLocation = WorkoutLocation.gym,
    this.availableEquipment = const {EquipmentType.bodyweight},
    this.currentWeightKg = 75,
    this.heightCm = 175,
    this.interestedInNutrition = true,
    this.interestedInProgress = true,
    this.notificationsEnabled = true,
    this.physicalRestrictions = '',
    this.trainingPreferences = const <String>{},
  });

  final BiologicalSex sex;
  final FitnessGoal primaryGoal;
  final ExperienceLevel experienceLevel;
  final int trainingDaysPerWeek;
  final int workoutDurationMinutes;
  final WorkoutLocation workoutLocation;
  final Set<EquipmentType> availableEquipment;
  final double currentWeightKg;
  final double heightCm;
  final bool interestedInNutrition;
  final bool interestedInProgress;
  final bool notificationsEnabled;
  final String physicalRestrictions;
  final Set<String> trainingPreferences;

  factory OnboardingProfileDraft.fromUser(UserProfile user) {
    return OnboardingProfileDraft(
      sex: user.sex,
      primaryGoal: user.primaryGoal,
      experienceLevel: user.experienceLevel,
      trainingDaysPerWeek: user.workoutDaysPerWeek,
      workoutDurationMinutes: user.workoutDurationMinutes,
      workoutLocation: user.workoutLocation,
      availableEquipment: user.availableEquipment.toSet(),
      currentWeightKg: user.currentWeightKg,
      heightCm: user.heightCm,
      interestedInNutrition: user.interestedInNutrition,
      interestedInProgress: user.interestedInProgress,
      notificationsEnabled: user.notificationsEnabled,
      physicalRestrictions: user.physicalRestrictions.join(', '),
      trainingPreferences: user.trainingPreferences.toSet(),
    );
  }

  OnboardingProfileDraft copyWith({
    BiologicalSex? sex,
    FitnessGoal? primaryGoal,
    ExperienceLevel? experienceLevel,
    int? trainingDaysPerWeek,
    int? workoutDurationMinutes,
    WorkoutLocation? workoutLocation,
    Set<EquipmentType>? availableEquipment,
    double? currentWeightKg,
    double? heightCm,
    bool? interestedInNutrition,
    bool? interestedInProgress,
    bool? notificationsEnabled,
    String? physicalRestrictions,
    Set<String>? trainingPreferences,
  }) {
    return OnboardingProfileDraft(
      sex: sex ?? this.sex,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      trainingDaysPerWeek: trainingDaysPerWeek ?? this.trainingDaysPerWeek,
      workoutDurationMinutes:
          workoutDurationMinutes ?? this.workoutDurationMinutes,
      workoutLocation: workoutLocation ?? this.workoutLocation,
      availableEquipment: availableEquipment ?? this.availableEquipment,
      currentWeightKg: currentWeightKg ?? this.currentWeightKg,
      heightCm: heightCm ?? this.heightCm,
      interestedInNutrition:
          interestedInNutrition ?? this.interestedInNutrition,
      interestedInProgress:
          interestedInProgress ?? this.interestedInProgress,
      notificationsEnabled:
          notificationsEnabled ?? this.notificationsEnabled,
      physicalRestrictions:
          physicalRestrictions ?? this.physicalRestrictions,
      trainingPreferences: trainingPreferences ?? this.trainingPreferences,
    );
  }

  @override
  List<Object?> get props => [
        sex,
        primaryGoal,
        experienceLevel,
        trainingDaysPerWeek,
        workoutDurationMinutes,
        workoutLocation,
        availableEquipment,
        currentWeightKg,
        heightCm,
        interestedInNutrition,
        interestedInProgress,
        notificationsEnabled,
        physicalRestrictions,
        trainingPreferences,
      ];
}
