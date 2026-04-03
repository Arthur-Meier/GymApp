import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/workout/data/models/workout_plan_model.dart';
import 'package:gym_app/features/workout/data/models/workout_session_model.dart';

final workoutLocalDataSourceProvider = Provider<WorkoutLocalDataSource>(
  (ref) => WorkoutLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class WorkoutLocalDataSource {
  const WorkoutLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<List<WorkoutPlanModel>> getPlans() async {
    final raw = _store.getString(AppStorageKeys.workoutPlans);
    if (raw == null) {
      await savePlans(_seedPlans);
      return _seedPlans;
    }

    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => WorkoutPlanModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<WorkoutSessionModel>> getHistory() async {
    final raw = _store.getString(AppStorageKeys.workoutHistory);
    if (raw == null) {
      await saveHistory(_seedHistory);
      return _seedHistory;
    }

    return (jsonDecode(raw) as List<dynamic>)
        .map((item) => WorkoutSessionModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> savePlans(List<WorkoutPlanModel> plans) async {
    await _store.setString(
      AppStorageKeys.workoutPlans,
      jsonEncode(plans.map((plan) => plan.toJson()).toList()),
    );
  }

  Future<void> saveHistory(List<WorkoutSessionModel> history) async {
    await _store.setString(
      AppStorageKeys.workoutHistory,
      jsonEncode(history.map((session) => session.toJson()).toList()),
    );
  }

  static const _seedPlans = [
    WorkoutPlanModel(
      id: 'plan-upper-lower',
      title: 'Upper / Lower Build',
      description: 'Foco em hipertrofia com progressão simples e boa recuperação.',
      splitLabel: 'Upper / Lower',
      estimatedDurationMinutes: 68,
      daysPerWeek: 4,
      days: [
        WorkoutDayModel(
          id: 'upper-a',
          name: 'Upper A',
          focus: 'Peito, costas e ombros',
          estimatedDurationMinutes: 70,
          exercises: [
            WorkoutExerciseModel(
              id: 'wa-01',
              exerciseId: 'bench-press',
              name: 'Supino reto',
              sets: 4,
              repRange: '6-8',
              restSeconds: 120,
              notes: 'Última série próxima de falha técnica.',
            ),
            WorkoutExerciseModel(
              id: 'wa-02',
              exerciseId: 'lat-pulldown',
              name: 'Puxada alta',
              sets: 4,
              repRange: '8-10',
              restSeconds: 90,
              notes: 'Segure 1 segundo no pico.',
            ),
            WorkoutExerciseModel(
              id: 'wa-03',
              exerciseId: 'overhead-press',
              name: 'Desenvolvimento militar',
              sets: 3,
              repRange: '8-10',
              restSeconds: 90,
              notes: 'Mantenha costelas encaixadas.',
            ),
          ],
        ),
        WorkoutDayModel(
          id: 'lower-a',
          name: 'Lower A',
          focus: 'Quadríceps e glúteos',
          estimatedDurationMinutes: 72,
          exercises: [
            WorkoutExerciseModel(
              id: 'wa-04',
              exerciseId: 'back-squat',
              name: 'Agachamento livre',
              sets: 4,
              repRange: '5-6',
              restSeconds: 150,
              notes: 'Suba com velocidade sem perder forma.',
            ),
            WorkoutExerciseModel(
              id: 'wa-05',
              exerciseId: 'hip-thrust',
              name: 'Hip thrust',
              sets: 4,
              repRange: '8-10',
              restSeconds: 120,
              notes: 'Pausa de 1 segundo na contração.',
            ),
            WorkoutExerciseModel(
              id: 'wa-06',
              exerciseId: 'romanian-deadlift',
              name: 'Terra romeno',
              sets: 3,
              repRange: '8-10',
              restSeconds: 120,
              notes: 'Amplitude guiada por mobilidade.',
            ),
          ],
        ),
        WorkoutDayModel(
          id: 'upper-b',
          name: 'Upper B',
          focus: 'Costas, peito e braços',
          estimatedDurationMinutes: 66,
          exercises: [
            WorkoutExerciseModel(
              id: 'wa-07',
              exerciseId: 'barbell-row',
              name: 'Remada curvada',
              sets: 4,
              repRange: '6-8',
              restSeconds: 120,
              notes: 'Segure tronco estável.',
            ),
            WorkoutExerciseModel(
              id: 'wa-08',
              exerciseId: 'incline-dumbbell-press',
              name: 'Supino inclinado com halteres',
              sets: 4,
              repRange: '8-10',
              restSeconds: 90,
              notes: 'Amplitude completa.',
            ),
            WorkoutExerciseModel(
              id: 'wa-09',
              exerciseId: 'biceps-curl',
              name: 'Rosca direta',
              sets: 3,
              repRange: '10-12',
              restSeconds: 75,
              notes: 'Controle a descida.',
            ),
          ],
        ),
        WorkoutDayModel(
          id: 'lower-b',
          name: 'Lower B',
          focus: 'Posteriores e cardio',
          estimatedDurationMinutes: 60,
          exercises: [
            WorkoutExerciseModel(
              id: 'wa-10',
              exerciseId: 'romanian-deadlift',
              name: 'Terra romeno',
              sets: 4,
              repRange: '6-8',
              restSeconds: 120,
              notes: 'Mantenha barra colada ao corpo.',
            ),
            WorkoutExerciseModel(
              id: 'wa-11',
              exerciseId: 'bike-erg',
              name: 'Bike ergométrica',
              sets: 1,
              repRange: '12 min',
              restSeconds: 0,
              notes: 'Zona 2 contínua.',
            ),
            WorkoutExerciseModel(
              id: 'wa-12',
              exerciseId: 'plank',
              name: 'Prancha frontal',
              sets: 3,
              repRange: '40-60 s',
              restSeconds: 45,
              notes: 'Respiração curta e costelas para baixo.',
            ),
          ],
        ),
      ],
    ),
    WorkoutPlanModel(
      id: 'plan-ppl',
      title: 'Push Pull Legs Express',
      description: 'Divisão compacta para 3 dias com execução rápida.',
      splitLabel: 'PPL',
      estimatedDurationMinutes: 58,
      daysPerWeek: 3,
      days: [
        WorkoutDayModel(
          id: 'push',
          name: 'Push',
          focus: 'Peito, ombro e tríceps',
          estimatedDurationMinutes: 58,
          exercises: [
            WorkoutExerciseModel(
              id: 'wb-01',
              exerciseId: 'bench-press',
              name: 'Supino reto',
              sets: 4,
              repRange: '6-8',
              restSeconds: 120,
              notes: 'Cadência controlada.',
            ),
            WorkoutExerciseModel(
              id: 'wb-02',
              exerciseId: 'overhead-press',
              name: 'Desenvolvimento militar',
              sets: 3,
              repRange: '8-10',
              restSeconds: 90,
              notes: 'Sem exagerar na lombar.',
            ),
            WorkoutExerciseModel(
              id: 'wb-03',
              exerciseId: 'rope-pushdown',
              name: 'Tríceps corda',
              sets: 3,
              repRange: '12-15',
              restSeconds: 60,
              notes: 'Termine abrindo a corda.',
            ),
          ],
        ),
        WorkoutDayModel(
          id: 'pull',
          name: 'Pull',
          focus: 'Costas e bíceps',
          estimatedDurationMinutes: 55,
          exercises: [
            WorkoutExerciseModel(
              id: 'wb-04',
              exerciseId: 'lat-pulldown',
              name: 'Puxada alta',
              sets: 4,
              repRange: '8-10',
              restSeconds: 90,
              notes: 'Peito aberto no topo.',
            ),
            WorkoutExerciseModel(
              id: 'wb-05',
              exerciseId: 'barbell-row',
              name: 'Remada curvada',
              sets: 4,
              repRange: '6-8',
              restSeconds: 120,
              notes: 'Inicie com quadril encaixado.',
            ),
            WorkoutExerciseModel(
              id: 'wb-06',
              exerciseId: 'biceps-curl',
              name: 'Rosca direta',
              sets: 3,
              repRange: '10-12',
              restSeconds: 60,
              notes: 'Suba sem balanço.',
            ),
          ],
        ),
        WorkoutDayModel(
          id: 'legs',
          name: 'Legs',
          focus: 'Quadríceps, posteriores e glúteos',
          estimatedDurationMinutes: 62,
          exercises: [
            WorkoutExerciseModel(
              id: 'wb-07',
              exerciseId: 'back-squat',
              name: 'Agachamento livre',
              sets: 4,
              repRange: '5-6',
              restSeconds: 150,
              notes: 'Força técnica.',
            ),
            WorkoutExerciseModel(
              id: 'wb-08',
              exerciseId: 'romanian-deadlift',
              name: 'Terra romeno',
              sets: 3,
              repRange: '8-10',
              restSeconds: 120,
              notes: 'Sinta posterior alongar.',
            ),
            WorkoutExerciseModel(
              id: 'wb-09',
              exerciseId: 'hip-thrust',
              name: 'Hip thrust',
              sets: 3,
              repRange: '10-12',
              restSeconds: 90,
              notes: 'Pausa no topo.',
            ),
          ],
        ),
      ],
    ),
  ];

  static final _seedHistory = [
    WorkoutSessionModel(
      id: 'session-01',
      planId: 'plan-upper-lower',
      planTitle: 'Upper / Lower Build',
      dayId: 'upper-a',
      dayLabel: 'Upper A',
      startedAt: DateTime.now().subtract(const Duration(days: 3, hours: 1)),
      endedAt: DateTime.now().subtract(const Duration(days: 3)),
      durationMinutes: 66,
      totalVolumeKg: 7340,
      exerciseLogs: const [
        WorkoutExerciseLogModel(
          exerciseId: 'bench-press',
          name: 'Supino reto',
          sets: [
            CompletedSetModel(index: 1, reps: 8, weightKg: 70, isCompleted: true),
            CompletedSetModel(index: 2, reps: 8, weightKg: 70, isCompleted: true),
            CompletedSetModel(index: 3, reps: 7, weightKg: 72.5, isCompleted: true),
          ],
        ),
      ],
    ),
    WorkoutSessionModel(
      id: 'session-02',
      planId: 'plan-upper-lower',
      planTitle: 'Upper / Lower Build',
      dayId: 'lower-a',
      dayLabel: 'Lower A',
      startedAt: DateTime.now().subtract(const Duration(days: 1, hours: 1)),
      endedAt: DateTime.now().subtract(const Duration(days: 1)),
      durationMinutes: 71,
      totalVolumeKg: 9120,
      exerciseLogs: const [
        WorkoutExerciseLogModel(
          exerciseId: 'back-squat',
          name: 'Agachamento livre',
          sets: [
            CompletedSetModel(index: 1, reps: 6, weightKg: 90, isCompleted: true),
            CompletedSetModel(index: 2, reps: 6, weightKg: 90, isCompleted: true),
            CompletedSetModel(index: 3, reps: 5, weightKg: 95, isCompleted: true),
          ],
        ),
      ],
    ),
  ];
}
