import 'package:equatable/equatable.dart';

enum BiologicalSex {
  female,
  male,
  nonBinary,
  preferNotToSay,
}

enum ExperienceLevel {
  beginner,
  intermediate,
  advanced,
}

enum FitnessGoal {
  fatLoss,
  hypertrophy,
  strength,
  endurance,
  health,
  sportsPerformance,
}

enum WorkoutLocation {
  gym,
  home,
  outdoors,
  hybrid,
}

enum EquipmentType {
  bodyweight,
  dumbbells,
  barbell,
  machines,
  bands,
  cable,
  kettlebell,
}

extension BiologicalSexX on BiologicalSex {
  String get label => switch (this) {
        BiologicalSex.female => 'Feminino',
        BiologicalSex.male => 'Masculino',
        BiologicalSex.nonBinary => 'Não-binário',
        BiologicalSex.preferNotToSay => 'Prefiro não informar',
      };
}

extension ExperienceLevelX on ExperienceLevel {
  String get label => switch (this) {
        ExperienceLevel.beginner => 'Iniciante',
        ExperienceLevel.intermediate => 'Intermediário',
        ExperienceLevel.advanced => 'Avançado',
      };
}

extension FitnessGoalX on FitnessGoal {
  String get label => switch (this) {
        FitnessGoal.fatLoss => 'Perda de gordura',
        FitnessGoal.hypertrophy => 'Hipertrofia',
        FitnessGoal.strength => 'Força',
        FitnessGoal.endurance => 'Condicionamento',
        FitnessGoal.health => 'Saúde',
        FitnessGoal.sportsPerformance => 'Performance esportiva',
      };
}

extension WorkoutLocationX on WorkoutLocation {
  String get label => switch (this) {
        WorkoutLocation.gym => 'Academia',
        WorkoutLocation.home => 'Casa',
        WorkoutLocation.outdoors => 'Ar livre',
        WorkoutLocation.hybrid => 'Híbrido',
      };
}

extension EquipmentTypeX on EquipmentType {
  String get label => switch (this) {
        EquipmentType.bodyweight => 'Peso corporal',
        EquipmentType.dumbbells => 'Halteres',
        EquipmentType.barbell => 'Barra',
        EquipmentType.machines => 'Máquinas',
        EquipmentType.bands => 'Elásticos',
        EquipmentType.cable => 'Cabos',
        EquipmentType.kettlebell => 'Kettlebell',
      };
}

class UserProfile extends Equatable {
  const UserProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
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

  String get fullName => '$firstName $lastName'.trim();

  String get initials {
    final names = [firstName, lastName].where((name) => name.isNotEmpty).toList();
    return names.map((name) => name.trim()[0].toUpperCase()).join();
  }

  UserProfile copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    DateTime? birthDate,
    BiologicalSex? sex,
    double? heightCm,
    double? currentWeightKg,
    ExperienceLevel? experienceLevel,
    FitnessGoal? primaryGoal,
    List<FitnessGoal>? secondaryGoals,
    int? workoutDaysPerWeek,
    int? workoutDurationMinutes,
    WorkoutLocation? workoutLocation,
    List<EquipmentType>? availableEquipment,
    List<String>? physicalRestrictions,
    List<String>? trainingPreferences,
    bool? interestedInNutrition,
    bool? interestedInProgress,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
  }) {
    return UserProfile(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      birthDate: birthDate ?? this.birthDate,
      sex: sex ?? this.sex,
      heightCm: heightCm ?? this.heightCm,
      currentWeightKg: currentWeightKg ?? this.currentWeightKg,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      secondaryGoals: secondaryGoals ?? this.secondaryGoals,
      workoutDaysPerWeek: workoutDaysPerWeek ?? this.workoutDaysPerWeek,
      workoutDurationMinutes:
          workoutDurationMinutes ?? this.workoutDurationMinutes,
      workoutLocation: workoutLocation ?? this.workoutLocation,
      availableEquipment: availableEquipment ?? this.availableEquipment,
      physicalRestrictions: physicalRestrictions ?? this.physicalRestrictions,
      trainingPreferences: trainingPreferences ?? this.trainingPreferences,
      interestedInNutrition:
          interestedInNutrition ?? this.interestedInNutrition,
      interestedInProgress:
          interestedInProgress ?? this.interestedInProgress,
      notificationsEnabled:
          notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted:
          onboardingCompleted ?? this.onboardingCompleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        email,
        birthDate,
        sex,
        heightCm,
        currentWeightKg,
        experienceLevel,
        primaryGoal,
        secondaryGoals,
        workoutDaysPerWeek,
        workoutDurationMinutes,
        workoutLocation,
        availableEquipment,
        physicalRestrictions,
        trainingPreferences,
        interestedInNutrition,
        interestedInProgress,
        notificationsEnabled,
        onboardingCompleted,
      ];
}
