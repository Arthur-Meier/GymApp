import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';

class ExerciseModel {
  const ExerciseModel({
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

  factory ExerciseModel.fromDomain(Exercise exercise) {
    return ExerciseModel(
      id: exercise.id,
      name: exercise.name,
      primaryMuscleGroup: exercise.primaryMuscleGroup,
      secondaryMuscleGroups: exercise.secondaryMuscleGroups,
      difficulty: exercise.difficulty,
      requiredEquipment: exercise.requiredEquipment,
      description: exercise.description,
      execution: exercise.execution,
      commonMistakes: exercise.commonMistakes,
      variations: exercise.variations,
      substitutions: exercise.substitutions,
      isFavorite: exercise.isFavorite,
    );
  }

  factory ExerciseModel.fromJson(Map<String, dynamic> json) {
    return ExerciseModel(
      id: json['id'] as String,
      name: json['name'] as String,
      primaryMuscleGroup:
          MuscleGroup.values.byName(json['primaryMuscleGroup'] as String),
      secondaryMuscleGroups: (json['secondaryMuscleGroups'] as List<dynamic>)
          .map((item) => MuscleGroup.values.byName(item as String))
          .toList(),
      difficulty:
          ExerciseDifficulty.values.byName(json['difficulty'] as String),
      requiredEquipment:
          EquipmentType.values.byName(json['requiredEquipment'] as String),
      description: json['description'] as String,
      execution: json['execution'] as String,
      commonMistakes: (json['commonMistakes'] as List<dynamic>)
          .map((item) => item as String)
          .toList(),
      variations: (json['variations'] as List<dynamic>)
          .map((item) => item as String)
          .toList(),
      substitutions: (json['substitutions'] as List<dynamic>)
          .map((item) => item as String)
          .toList(),
      isFavorite: json['isFavorite'] as bool,
    );
  }

  Exercise toDomain() {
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
      isFavorite: isFavorite,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'primaryMuscleGroup': primaryMuscleGroup.name,
      'secondaryMuscleGroups':
          secondaryMuscleGroups.map((item) => item.name).toList(),
      'difficulty': difficulty.name,
      'requiredEquipment': requiredEquipment.name,
      'description': description,
      'execution': execution,
      'commonMistakes': commonMistakes,
      'variations': variations,
      'substitutions': substitutions,
      'isFavorite': isFavorite,
    };
  }
}
