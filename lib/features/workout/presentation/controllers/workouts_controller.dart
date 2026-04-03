import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/workout/data/repositories/local_workout_repository.dart';
import 'package:gym_app/features/workout/domain/entities/workout_plan.dart';
import 'package:gym_app/features/workout/domain/entities/workout_session.dart';

final workoutsControllerProvider =
    NotifierProvider<WorkoutsController, WorkoutsState>(
  WorkoutsController.new,
);

class WorkoutsState extends Equatable {
  const WorkoutsState({
    this.plans = const [],
    this.history = const [],
    this.isLoading = true,
  });

  final List<WorkoutPlan> plans;
  final List<WorkoutSession> history;
  final bool isLoading;

  WorkoutDay? get todayWorkout {
    if (plans.isEmpty) {
      return null;
    }

    final plan = plans.first;
    final index = (DateTime.now().weekday - 1) % plan.days.length;
    return plan.days[index];
  }

  int get trainingStreak {
    if (history.isEmpty) {
      return 0;
    }

    final dates = history
        .map((session) => DateTime(session.endedAt.year, session.endedAt.month, session.endedAt.day))
        .toSet()
        .toList()
      ..sort((a, b) => b.compareTo(a));

    var streak = 0;
    var expected = DateTime.now();
    for (final date in dates) {
      final normalizedExpected =
          DateTime(expected.year, expected.month, expected.day);
      final normalizedDate = DateTime(date.year, date.month, date.day);
      if (normalizedDate == normalizedExpected ||
          normalizedDate ==
              normalizedExpected.subtract(const Duration(days: 1)) &&
              streak == 0) {
        streak += 1;
        expected = normalizedExpected.subtract(const Duration(days: 1));
        continue;
      }
      break;
    }
    return streak;
  }

  WorkoutsState copyWith({
    List<WorkoutPlan>? plans,
    List<WorkoutSession>? history,
    bool? isLoading,
  }) {
    return WorkoutsState(
      plans: plans ?? this.plans,
      history: history ?? this.history,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [plans, history, isLoading];
}

class WorkoutsController extends Notifier<WorkoutsState> {
  @override
  WorkoutsState build() {
    unawaited(_load());
    return const WorkoutsState();
  }

  Future<void> _load() async {
    final repository = ref.read(workoutRepositoryProvider);
    final plansResult = await repository.getPlans();
    final historyResult = await repository.getHistory();

    state = state.copyWith(
      plans: plansResult.when(
        success: (data) => data,
        failure: (_) => const [],
      ),
      history: historyResult.when(
        success: (data) => data..sort((a, b) => b.endedAt.compareTo(a.endedAt)),
        failure: (_) => const [],
      ),
      isLoading: false,
    );
  }

  Future<void> saveSession(WorkoutSession session) async {
    await ref.read(workoutRepositoryProvider).saveSession(session);
    state = state.copyWith(
      history: [session, ...state.history]
        ..sort((a, b) => b.endedAt.compareTo(a.endedAt)),
    );
  }
}
