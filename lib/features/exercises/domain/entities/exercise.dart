import 'package:equatable/equatable.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';

enum MuscleGroup {
  chest,
  back,
  shoulders,
  quadriceps,
  hamstrings,
  glutes,
  biceps,
  triceps,
  core,
  cardio,
}

enum ExerciseDifficulty {
  beginner,
  intermediate,
  advanced,
}

extension MuscleGroupX on MuscleGroup {
  String get label => switch (this) {
        MuscleGroup.chest => 'Peito',
        MuscleGroup.back => 'Costas',
        MuscleGroup.shoulders => 'Ombros',
        MuscleGroup.quadriceps => 'Quadríceps',
        MuscleGroup.hamstrings => 'Posteriores',
        MuscleGroup.glutes => 'Glúteos',
        MuscleGroup.biceps => 'Bíceps',
        MuscleGroup.triceps => 'Tríceps',
        MuscleGroup.core => 'Core',
        MuscleGroup.cardio => 'Cardio',
      };
}

extension ExerciseDifficultyX on ExerciseDifficulty {
  String get label => switch (this) {
        ExerciseDifficulty.beginner => 'Iniciante',
        ExerciseDifficulty.intermediate => 'Intermediário',
        ExerciseDifficulty.advanced => 'Avançado',
      };
}

class Exercise extends Equatable {
  const Exercise({
    required this.id,
    required this.name,
    required this.primaryMuscleGroup,
    required this.secondaryMuscleGroups,
    required this.difficulty,
    required this.requiredEquipment,
    required this.description,
    required this.execution,
    required this.commonMistakes,
    required this.variations,
    required this.substitutions,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final MuscleGroup primaryMuscleGroup;
  final List<MuscleGroup> secondaryMuscleGroups;
  final ExerciseDifficulty difficulty;
  final EquipmentType requiredEquipment;
  final String description;
  final String execution;
  final List<String> commonMistakes;
  final List<String> variations;
  final List<String> substitutions;
  final bool isFavorite;

  Exercise copyWith({
    bool? isFavorite,
  }) {
    return Exercise(
      id: id,
      name: name,
      primaryMuscleGroup: primaryMuscleGroup,
      secondaryMuscleGroups: secondaryMuscleGroups,
      difficulty: difficulty,
      requiredEquipment: requiredEquipment,
      description: description,
      execution: execution,
      commonMistakes: commonMistakes,
      variations: variations,
      substitutions: substitutions,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        primaryMuscleGroup,
        secondaryMuscleGroups,
        difficulty,
        requiredEquipment,
        description,
        execution,
        commonMistakes,
        variations,
        substitutions,
        isFavorite,
      ];
}
