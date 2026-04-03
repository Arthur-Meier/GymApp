import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/exercises/data/models/exercise_model.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';

final exerciseLocalDataSourceProvider = Provider<ExerciseLocalDataSource>(
  (ref) => ExerciseLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class ExerciseLocalDataSource {
  const ExerciseLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<List<ExerciseModel>> getExercises() async {
    final raw = _store.getString(AppStorageKeys.exerciseCatalog);
    if (raw == null) {
      await saveExercises(_seedExercises);
      return _seedExercises;
    }

    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => ExerciseModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveExercises(List<ExerciseModel> exercises) async {
    await _store.setString(
      AppStorageKeys.exerciseCatalog,
      jsonEncode(exercises.map((exercise) => exercise.toJson()).toList()),
    );
  }

  static const _seedExercises = [
    ExerciseModel(
      id: 'bench-press',
      name: 'Supino reto',
      primaryMuscleGroup: MuscleGroup.chest,
      secondaryMuscleGroups: [MuscleGroup.shoulders, MuscleGroup.triceps],
      difficulty: ExerciseDifficulty.intermediate,
      requiredEquipment: EquipmentType.barbell,
      description: 'Pressão horizontal clássica para peito e força global.',
      execution:
          'Mantenha escápulas apoiadas, pés firmes e desça a barra com controle até a linha média do peito.',
      commonMistakes: ['Cotovelo muito aberto', 'Perder apoio dos pés'],
      variations: ['Supino com halteres', 'Supino inclinado'],
      substitutions: ['Chest press na máquina', 'Flexão de braço'],
    ),
    ExerciseModel(
      id: 'incline-dumbbell-press',
      name: 'Supino inclinado com halteres',
      primaryMuscleGroup: MuscleGroup.chest,
      secondaryMuscleGroups: [MuscleGroup.shoulders, MuscleGroup.triceps],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.dumbbells,
      description: 'Trabalha peitoral superior com amplitude mais livre.',
      execution: 'Desça os halteres até formar 90 graus no cotovelo e suba sem colidir os punhos.',
      commonMistakes: ['Inclinação excessiva', 'Punhos soltos'],
      variations: ['Press neutro', 'Supino inclinado máquina'],
      substitutions: ['Flexão declinada', 'Chest press inclinado'],
    ),
    ExerciseModel(
      id: 'lat-pulldown',
      name: 'Puxada alta',
      primaryMuscleGroup: MuscleGroup.back,
      secondaryMuscleGroups: [MuscleGroup.biceps, MuscleGroup.shoulders],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.cable,
      description: 'Base segura para desenvolver dorsais e controle escapular.',
      execution: 'Inicie deprimindo as escápulas e puxe a barra até a parte alta do peito.',
      commonMistakes: ['Puxar atrás da cabeça', 'Balançar o tronco'],
      variations: ['Pegada neutra', 'Pegada supinada'],
      substitutions: ['Barra fixa assistida', 'Remada alta na máquina'],
    ),
    ExerciseModel(
      id: 'barbell-row',
      name: 'Remada curvada',
      primaryMuscleGroup: MuscleGroup.back,
      secondaryMuscleGroups: [MuscleGroup.biceps, MuscleGroup.core],
      difficulty: ExerciseDifficulty.advanced,
      requiredEquipment: EquipmentType.barbell,
      description: 'Exercício forte para espessura dorsal e estabilidade do tronco.',
      execution: 'Mantenha quadril recuado, coluna neutra e traga a barra para a linha do umbigo.',
      commonMistakes: ['Arredondar lombar', 'Usar embalo excessivo'],
      variations: ['Remada Pendlay', 'Remada unilateral'],
      substitutions: ['Remada baixa no cabo', 'Remada na máquina'],
    ),
    ExerciseModel(
      id: 'overhead-press',
      name: 'Desenvolvimento militar',
      primaryMuscleGroup: MuscleGroup.shoulders,
      secondaryMuscleGroups: [MuscleGroup.triceps, MuscleGroup.core],
      difficulty: ExerciseDifficulty.intermediate,
      requiredEquipment: EquipmentType.barbell,
      description: 'Press vertical para força de ombros e estabilidade.',
      execution: 'Glúteos contraídos, costelas encaixadas e barra sobe em linha reta.',
      commonMistakes: ['Hiperextensão lombar', 'Barra longe do corpo'],
      variations: ['Desenvolvimento com halteres', 'Arnold press'],
      substitutions: ['Shoulder press máquina', 'Elevação lateral'],
    ),
    ExerciseModel(
      id: 'back-squat',
      name: 'Agachamento livre',
      primaryMuscleGroup: MuscleGroup.quadriceps,
      secondaryMuscleGroups: [MuscleGroup.glutes, MuscleGroup.core],
      difficulty: ExerciseDifficulty.advanced,
      requiredEquipment: EquipmentType.barbell,
      description: 'Movimento base para força e hipertrofia de membros inferiores.',
      execution: 'Descida controlada com joelhos acompanhando a ponta do pé e tronco firme.',
      commonMistakes: ['Valgo de joelho', 'Perder profundidade por mobilidade'],
      variations: ['Front squat', 'Goblet squat'],
      substitutions: ['Leg press', 'Hack squat'],
    ),
    ExerciseModel(
      id: 'romanian-deadlift',
      name: 'Levantamento terra romeno',
      primaryMuscleGroup: MuscleGroup.hamstrings,
      secondaryMuscleGroups: [MuscleGroup.glutes, MuscleGroup.back],
      difficulty: ExerciseDifficulty.intermediate,
      requiredEquipment: EquipmentType.barbell,
      description: 'Excelente para posteriores e consciência de quadril.',
      execution: 'Deslize a barra próxima às pernas e pare quando perder a coluna neutra.',
      commonMistakes: ['Dobrar demais os joelhos', 'Barra distante do corpo'],
      variations: ['RDL com halteres', 'Stiff'],
      substitutions: ['Mesa flexora', 'Hip hinge com kettlebell'],
    ),
    ExerciseModel(
      id: 'hip-thrust',
      name: 'Hip thrust',
      primaryMuscleGroup: MuscleGroup.glutes,
      secondaryMuscleGroups: [MuscleGroup.hamstrings, MuscleGroup.core],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.barbell,
      description: 'Movimento-chave para glúteos com baixa sobrecarga axial.',
      execution: 'Suba o quadril até alinhar joelhos, quadris e ombros sem exagerar na lombar.',
      commonMistakes: ['Cervical estendida', 'Amplitude curta'],
      variations: ['Glute bridge', 'Hip thrust unilateral'],
      substitutions: ['Leg press pés altos', 'Cadeira abdutora'],
    ),
    ExerciseModel(
      id: 'biceps-curl',
      name: 'Rosca direta',
      primaryMuscleGroup: MuscleGroup.biceps,
      secondaryMuscleGroups: [MuscleGroup.core],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.barbell,
      description: 'Padrão básico para flexão de cotovelo.',
      execution: 'Mantenha cotovelos estáveis e suba a barra sem jogar o tronco para trás.',
      commonMistakes: ['Usar impulso', 'Punho quebrado'],
      variations: ['Rosca alternada', 'Rosca martelo'],
      substitutions: ['Rosca na polia', 'Rosca na máquina'],
    ),
    ExerciseModel(
      id: 'rope-pushdown',
      name: 'Tríceps corda',
      primaryMuscleGroup: MuscleGroup.triceps,
      secondaryMuscleGroups: [MuscleGroup.shoulders],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.cable,
      description: 'Isolamento eficiente e estável para tríceps.',
      execution: 'Fixe o ombro, estenda os cotovelos e termine abrindo a corda na base.',
      commonMistakes: ['Mover o ombro', 'Parar antes da extensão completa'],
      variations: ['Barra V', 'Extensão acima da cabeça'],
      substitutions: ['Mergulho no banco', 'Tríceps máquina'],
    ),
    ExerciseModel(
      id: 'plank',
      name: 'Prancha frontal',
      primaryMuscleGroup: MuscleGroup.core,
      secondaryMuscleGroups: [MuscleGroup.shoulders],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.bodyweight,
      description: 'Anti-extensão simples para estabilidade do tronco.',
      execution: 'Aproxime costelas da pelve e mantenha linha reta do ombro ao tornozelo.',
      commonMistakes: ['Quadril muito alto', 'Lombar cedendo'],
      variations: ['Prancha com toques', 'RKC plank'],
      substitutions: ['Dead bug', 'Bird dog'],
    ),
    ExerciseModel(
      id: 'bike-erg',
      name: 'Bike ergométrica',
      primaryMuscleGroup: MuscleGroup.cardio,
      secondaryMuscleGroups: [MuscleGroup.quadriceps, MuscleGroup.glutes],
      difficulty: ExerciseDifficulty.beginner,
      requiredEquipment: EquipmentType.machines,
      description: 'Cardio de baixo impacto com controle preciso de zona.',
      execution: 'Mantenha cadência constante e ajuste a carga para a zona desejada.',
      commonMistakes: ['Tensão excessiva nos ombros', 'Começar muito forte'],
      variations: ['Sprint intervalado', 'LISS contínuo'],
      substitutions: ['Esteira inclinada', 'Remo'],
    ),
  ];
}
