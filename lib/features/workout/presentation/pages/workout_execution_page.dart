import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/habits/presentation/controllers/habits_controller.dart';
import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';
import 'package:gym_app/features/workout/domain/entities/workout_session.dart';
import 'package:gym_app/features/workout/presentation/controllers/workouts_controller.dart';
import 'package:gym_app/shared/design_system/tokens/app_spacing.dart';
import 'package:gym_app/shared/layout/app_responsive.dart';
import 'package:gym_app/shared/widgets/app_button.dart';
import 'package:gym_app/shared/widgets/app_empty_state.dart';
import 'package:gym_app/shared/widgets/app_surface.dart';

class WorkoutExecutionPage extends ConsumerStatefulWidget {
  const WorkoutExecutionPage({
    super.key,
    required this.planId,
    required this.dayId,
  });

  final String planId;
  final String dayId;

  @override
  ConsumerState<WorkoutExecutionPage> createState() =>
      _WorkoutExecutionPageState();
}

class _WorkoutExecutionPageState extends ConsumerState<WorkoutExecutionPage> {
  late final DateTime _startedAt;
  Timer? _restTimer;
  int _remainingRestSeconds = 0;
  List<_EditableExerciseState> _exerciseStates = const [];

  @override
  void initState() {
    super.initState();
    _startedAt = DateTime.now();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _hydrateState();
    });
  }

  @override
  void dispose() {
    _restTimer?.cancel();
    super.dispose();
  }

  void _hydrateState() {
    final day = _currentDay;
    if (day == null) {
      return;
    }

    setState(() {
      _exerciseStates = day.exercises.map((exercise) {
        final baseReps = _extractBaseReps(exercise.repRange);
        return _EditableExerciseState(
          exercise: exercise,
          sets: List.generate(
            exercise.sets,
            (index) => _EditableSetState(
              index: index + 1,
              reps: baseReps,
              weightKg: 0,
              isCompleted: false,
            ),
          ),
        );
      }).toList();
    });
  }

  WorkoutPlan? get _currentPlan {
    return ref
        .read(workoutsControllerProvider)
        .plans
        .where((plan) => plan.id == widget.planId)
        .firstOrNull;
  }

  WorkoutDay? get _currentDay {
    return _currentPlan?.days.where((day) => day.id == widget.dayId).firstOrNull;
  }

  void _adjustReps(int exerciseIndex, int setIndex, int delta) {
    setState(() {
      final current = _exerciseStates[exerciseIndex].sets[setIndex];
      _exerciseStates[exerciseIndex].sets[setIndex] = current.copyWith(
        reps: (current.reps + delta).clamp(1, 30),
      );
    });
  }

  void _adjustWeight(int exerciseIndex, int setIndex, double delta) {
    setState(() {
      final current = _exerciseStates[exerciseIndex].sets[setIndex];
      final nextWeight = (current.weightKg + delta).clamp(0, 400).toDouble();
      _exerciseStates[exerciseIndex].sets[setIndex] = current.copyWith(
        weightKg: (nextWeight * 2).round() / 2,
      );
    });
  }

  void _toggleSetCompletion(int exerciseIndex, int setIndex) {
    setState(() {
      final current = _exerciseStates[exerciseIndex].sets[setIndex];
      final updated = current.copyWith(isCompleted: !current.isCompleted);
      _exerciseStates[exerciseIndex].sets[setIndex] = updated;
      if (updated.isCompleted) {
        _startRestTimer(_exerciseStates[exerciseIndex].exercise.restSeconds);
      }
    });
  }

  void _startRestTimer(int seconds) {
    _restTimer?.cancel();
    if (seconds == 0) {
      setState(() => _remainingRestSeconds = 0);
      return;
    }

    setState(() => _remainingRestSeconds = seconds);
    _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingRestSeconds <= 1) {
        timer.cancel();
        if (mounted) {
          setState(() => _remainingRestSeconds = 0);
        }
        return;
      }
      if (mounted) {
        setState(() => _remainingRestSeconds -= 1);
      }
    });
  }

  Future<void> _finishWorkout() async {
    final plan = _currentPlan;
    final day = _currentDay;
    if (plan == null || day == null) {
      return;
    }

    final endedAt = DateTime.now();
    final durationMinutes = endedAt.difference(_startedAt).inMinutes == 0
        ? 1
        : endedAt.difference(_startedAt).inMinutes;
    final logs = _exerciseStates.map((exerciseState) {
      return WorkoutExerciseLog(
        exerciseId: exerciseState.exercise.exerciseId,
        name: exerciseState.exercise.name,
        sets: exerciseState.sets.map((set) {
          return CompletedSet(
            index: set.index,
            reps: set.reps,
            weightKg: set.weightKg,
            isCompleted: set.isCompleted,
          );
        }).toList(),
      );
    }).toList();

    final totalVolume = logs.fold<double>(0, (sum, log) {
      return sum +
          log.sets.fold<double>(0, (setSum, set) {
            if (!set.isCompleted) {
              return setSum;
            }
            return setSum + (set.reps * set.weightKg);
          });
    });

    final session = WorkoutSession(
      id: 'session-${DateTime.now().millisecondsSinceEpoch}',
      planId: plan.id,
      planTitle: plan.title,
      dayId: day.id,
      dayLabel: day.name,
      startedAt: _startedAt,
      endedAt: endedAt,
      durationMinutes: durationMinutes,
      totalVolumeKg: totalVolume,
      exerciseLogs: logs,
    );

    await ref.read(workoutsControllerProvider.notifier).saveSession(session);
    await ref.read(habitsControllerProvider.notifier).markWorkoutCompleted(true);

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Treino concluido e salvo no historico.')),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final day = _currentDay;
    final plan = _currentPlan;
    if (day == null || plan == null) {
      return const Scaffold(
        body: Center(
          child: AppEmptyState(
            title: 'Treino nao encontrado',
            description: 'Volte para o plano e selecione outro dia.',
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${plan.title} • ${day.name}',
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final spec = AppResponsiveSpec.fromWidth(constraints.maxWidth);

          return ListView(
            padding: spec.pagePadding(),
            children: [
              AppPageContent(
                child: Column(
                  children: [
                    if (_remainingRestSeconds > 0) ...[
                      AppSurface(
                        child: Row(
                          children: [
                            const Icon(Icons.timer_outlined),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Text(
                                'Descanso em andamento: ${_remainingRestSeconds}s',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    ..._exerciseStates.indexed.map((entry) {
                      final exerciseIndex = entry.$1;
                      final exerciseState = entry.$2;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: AppSurface(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exerciseState.exercise.name,
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                '${exerciseState.exercise.sets} series • ${exerciseState.exercise.repRange} • descanso ${exerciseState.exercise.restSeconds}s',
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(exerciseState.exercise.notes),
                              const SizedBox(height: AppSpacing.lg),
                              ...exerciseState.sets.indexed.map((setEntry) {
                                final setIndex = setEntry.$1;
                                final setState = setEntry.$2;
                                return Padding(
                                  padding:
                                      const EdgeInsets.only(bottom: AppSpacing.sm),
                                  child: _SetRow(
                                    setState: setState,
                                    onDecrementReps: () =>
                                        _adjustReps(exerciseIndex, setIndex, -1),
                                    onIncrementReps: () =>
                                        _adjustReps(exerciseIndex, setIndex, 1),
                                    onDecrementWeight: () =>
                                        _adjustWeight(exerciseIndex, setIndex, -2.5),
                                    onIncrementWeight: () =>
                                        _adjustWeight(exerciseIndex, setIndex, 2.5),
                                    onToggleCompleted: () =>
                                        _toggleSetCompletion(exerciseIndex, setIndex),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: 'Concluir treino',
                      icon: Icons.check_circle_outline_rounded,
                      onPressed: _finishWorkout,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _SetRow extends StatelessWidget {
  const _SetRow({
    required this.setState,
    required this.onDecrementReps,
    required this.onIncrementReps,
    required this.onDecrementWeight,
    required this.onIncrementWeight,
    required this.onToggleCompleted,
  });

  final _EditableSetState setState;
  final VoidCallback onDecrementReps;
  final VoidCallback onIncrementReps;
  final VoidCallback onDecrementWeight;
  final VoidCallback onIncrementWeight;
  final VoidCallback onToggleCompleted;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: setState.isCompleted
            ? colorScheme.primary.withValues(alpha: 0.12)
            : colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(20),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 560;

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      'Serie ${setState.index}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    IconButton.filledTonal(
                      onPressed: onToggleCompleted,
                      icon: Icon(
                        setState.isCompleted
                            ? Icons.check_rounded
                            : Icons.radio_button_unchecked_rounded,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                _StepperField(
                  label: 'Reps',
                  value: '${setState.reps}',
                  onMinus: onDecrementReps,
                  onPlus: onIncrementReps,
                ),
                const SizedBox(height: AppSpacing.sm),
                _StepperField(
                  label: 'Carga',
                  value: '${setState.weightKg.toStringAsFixed(1)} kg',
                  onMinus: onDecrementWeight,
                  onPlus: onIncrementWeight,
                ),
              ],
            );
          }

          return Row(
            children: [
              SizedBox(
                width: 72,
                child: Text(
                  'S${setState.index}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Expanded(
                child: _StepperField(
                  label: 'Reps',
                  value: '${setState.reps}',
                  onMinus: onDecrementReps,
                  onPlus: onIncrementReps,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: _StepperField(
                  label: 'Carga',
                  value: '${setState.weightKg.toStringAsFixed(1)} kg',
                  onMinus: onDecrementWeight,
                  onPlus: onIncrementWeight,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              IconButton.filledTonal(
                onPressed: onToggleCompleted,
                icon: Icon(
                  setState.isCompleted
                      ? Icons.check_rounded
                      : Icons.radio_button_unchecked_rounded,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StepperField extends StatelessWidget {
  const _StepperField({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });

  final String label;
  final String value;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const SizedBox(height: 4),
        Row(
          children: [
            IconButton.outlined(
              onPressed: onMinus,
              icon: const Icon(Icons.remove_rounded),
            ),
            Expanded(
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton.outlined(
              onPressed: onPlus,
              icon: const Icon(Icons.add_rounded),
            ),
          ],
        ),
      ],
    );
  }
}

class _EditableExerciseState {
  _EditableExerciseState({
    required this.exercise,
    required this.sets,
  });

  final WorkoutExercise exercise;
  final List<_EditableSetState> sets;
}

class _EditableSetState {
  const _EditableSetState({
    required this.index,
    required this.reps,
    required this.weightKg,
    required this.isCompleted,
  });

  final int index;
  final int reps;
  final double weightKg;
  final bool isCompleted;

  _EditableSetState copyWith({
    int? reps,
    double? weightKg,
    bool? isCompleted,
  }) {
    return _EditableSetState(
      index: index,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

int _extractBaseReps(String repRange) {
  final numbers = RegExp(r'\d+').allMatches(repRange).map((match) {
    return int.parse(match.group(0)!);
  }).toList();
  return numbers.isEmpty ? 8 : numbers.first;
}
