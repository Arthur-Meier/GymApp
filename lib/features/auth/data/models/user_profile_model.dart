import 'package:gym_app/features/auth/domain/entities/user_profile.dart';

class UserProfileModel {
  const UserProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    this.birthDate,
    this.sex = BiologicalSex.preferNotToSay,
    this.heightCm = 175,
    this.currentWeightKg = 75,
    this.experienceLevel = ExperienceLevel.beginner,
    this.primaryGoal = FitnessGoal.health,
    this.secondaryGoals = const [],
    this.workoutDaysPerWeek = 3,
    this.workoutDurationMinutes = 60,
    this.workoutLocation = WorkoutLocation.gym,
    this.availableEquipment = const [EquipmentType.bodyweight],
    this.physicalRestrictions = const [],
    this.trainingPreferences = const [],
    this.interestedInNutrition = true,
    this.interestedInProgress = true,
    this.notificationsEnabled = true,
    this.onboardingCompleted = false,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final DateTime? birthDate;
  final BiologicalSex sex;
  final double heightCm;
  final double currentWeightKg;
  final ExperienceLevel experienceLevel;
  final FitnessGoal primaryGoal;
  final List<FitnessGoal> secondaryGoals;
  final int workoutDaysPerWeek;
  final int workoutDurationMinutes;
  final WorkoutLocation workoutLocation;
  final List<EquipmentType> availableEquipment;
  final List<String> physicalRestrictions;
  final List<String> trainingPreferences;
  final bool interestedInNutrition;
  final bool interestedInProgress;
  final bool notificationsEnabled;
  final bool onboardingCompleted;

  factory UserProfileModel.fromDomain(
    UserProfile user, {
    required String password,
  }) {
    return UserProfileModel(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      email: user.email,
      password: password,
      birthDate: user.birthDate,
      sex: user.sex,
      heightCm: user.heightCm,
      currentWeightKg: user.currentWeightKg,
      experienceLevel: user.experienceLevel,
      primaryGoal: user.primaryGoal,
      secondaryGoals: user.secondaryGoals,
      workoutDaysPerWeek: user.workoutDaysPerWeek,
      workoutDurationMinutes: user.workoutDurationMinutes,
      workoutLocation: user.workoutLocation,
      availableEquipment: user.availableEquipment,
      physicalRestrictions: user.physicalRestrictions,
      trainingPreferences: user.trainingPreferences,
      interestedInNutrition: user.interestedInNutrition,
      interestedInProgress: user.interestedInProgress,
      notificationsEnabled: user.notificationsEnabled,
      onboardingCompleted: user.onboardingCompleted,
    );
  }

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      birthDate: json['birthDate'] == null
          ? null
          : DateTime.parse(json['birthDate'] as String),
      sex: BiologicalSex.values.byName(json['sex'] as String),
      heightCm: (json['heightCm'] as num).toDouble(),
      currentWeightKg: (json['currentWeightKg'] as num).toDouble(),
      experienceLevel:
          ExperienceLevel.values.byName(json['experienceLevel'] as String),
      primaryGoal: FitnessGoal.values.byName(json['primaryGoal'] as String),
      secondaryGoals: (json['secondaryGoals'] as List<dynamic>)
          .map((goal) => FitnessGoal.values.byName(goal as String))
          .toList(),
      workoutDaysPerWeek: json['workoutDaysPerWeek'] as int,
      workoutDurationMinutes: json['workoutDurationMinutes'] as int,
      workoutLocation:
          WorkoutLocation.values.byName(json['workoutLocation'] as String),
      availableEquipment: (json['availableEquipment'] as List<dynamic>)
          .map((item) => EquipmentType.values.byName(item as String))
          .toList(),
      physicalRestrictions: (json['physicalRestrictions'] as List<dynamic>)
          .map((item) => item as String)
          .toList(),
      trainingPreferences: (json['trainingPreferences'] as List<dynamic>)
          .map((item) => item as String)
          .toList(),
      interestedInNutrition: json['interestedInNutrition'] as bool,
      interestedInProgress: json['interestedInProgress'] as bool,
      notificationsEnabled: json['notificationsEnabled'] as bool,
      onboardingCompleted: json['onboardingCompleted'] as bool,
    );
  }

  UserProfile toDomain() {
    return UserProfile(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      birthDate: birthDate,
      sex: sex,
      heightCm: heightCm,
      currentWeightKg: currentWeightKg,
      experienceLevel: experienceLevel,
      primaryGoal: primaryGoal,
      secondaryGoals: secondaryGoals,
      workoutDaysPerWeek: workoutDaysPerWeek,
      workoutDurationMinutes: workoutDurationMinutes,
      workoutLocation: workoutLocation,
      availableEquipment: availableEquipment,
      physicalRestrictions: physicalRestrictions,
      trainingPreferences: trainingPreferences,
      interestedInNutrition: interestedInNutrition,
      interestedInProgress: interestedInProgress,
      notificationsEnabled: notificationsEnabled,
      onboardingCompleted: onboardingCompleted,
    );
  }

  UserProfileModel copyWith({
    String? password,
    UserProfile? domain,
  }) {
    if (domain case final user?) {
      return UserProfileModel.fromDomain(
        user,
        password: password ?? this.password,
      );
    }

    return UserProfileModel(
      id: id,
      firstName: firstName,
      lastName: lastName,
      email: email,
      password: password ?? this.password,
      birthDate: birthDate,
      sex: sex,
      heightCm: heightCm,
      currentWeightKg: currentWeightKg,
      experienceLevel: experienceLevel,
      primaryGoal: primaryGoal,
      secondaryGoals: secondaryGoals,
      workoutDaysPerWeek: workoutDaysPerWeek,
      workoutDurationMinutes: workoutDurationMinutes,
      workoutLocation: workoutLocation,
      availableEquipment: availableEquipment,
      physicalRestrictions: physicalRestrictions,
      trainingPreferences: trainingPreferences,
      interestedInNutrition: interestedInNutrition,
      interestedInProgress: interestedInProgress,
      notificationsEnabled: notificationsEnabled,
      onboardingCompleted: onboardingCompleted,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'password': password,
      'birthDate': birthDate?.toIso8601String(),
      'sex': sex.name,
      'heightCm': heightCm,
      'currentWeightKg': currentWeightKg,
      'experienceLevel': experienceLevel.name,
      'primaryGoal': primaryGoal.name,
      'secondaryGoals': secondaryGoals.map((item) => item.name).toList(),
      'workoutDaysPerWeek': workoutDaysPerWeek,
      'workoutDurationMinutes': workoutDurationMinutes,
      'workoutLocation': workoutLocation.name,
      'availableEquipment': availableEquipment.map((item) => item.name).toList(),
      'physicalRestrictions': physicalRestrictions,
      'trainingPreferences': trainingPreferences,
      'interestedInNutrition': interestedInNutrition,
      'interestedInProgress': interestedInProgress,
      'notificationsEnabled': notificationsEnabled,
      'onboardingCompleted': onboardingCompleted,
    };
  }
}
