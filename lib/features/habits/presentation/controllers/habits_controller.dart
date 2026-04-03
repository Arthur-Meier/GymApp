import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/date_time_x.dart';
import 'package:gym_app/features/habits/data/repositories/local_habits_repository.dart';
import 'package:gym_app/features/habits/domain/entities/habit_entry.dart';

final habitsControllerProvider =
    NotifierProvider<HabitsController, HabitsState>(HabitsController.new);

class HabitsState extends Equatable {
  const HabitsState({
    this.entries = const [],
    this.isLoading = true,
  });

  final List<HabitEntry> entries;
  final bool isLoading;

  HabitEntry get today {
    final today = DateTime.now().startOfDay;
    return entries.where((entry) => entry.date.isSameDate(today)).firstOrNull ??
        HabitEntry(date: today);
  }

  double get weeklyAdherence {
    if (entries.isEmpty) {
      return 0;
    }

    final total = entries
        .map((entry) => entry.adherenceScore)
        .reduce((value, element) => value + element);
    return total / entries.length;
  }

  HabitsState copyWith({
    List<HabitEntry>? entries,
    bool? isLoading,
  }) {
    return HabitsState(
      entries: entries ?? this.entries,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [entries, isLoading];
}

class HabitsController extends Notifier<HabitsState> {
  @override
  HabitsState build() {
    unawaited(_load());
    return const HabitsState();
  }

  Future<void> _load() async {
    final result = await ref.read(habitsRepositoryProvider).getEntries();
    state = state.copyWith(
      entries: result.when(
        success: (data) => data..sort((a, b) => a.date.compareTo(b.date)),
        failure: (_) => const [],
      ),
      isLoading: false,
    );
  }

  Future<void> updateToday(HabitEntry updatedEntry) async {
    final entries = [...state.entries];
    final index = entries.indexWhere(
      (entry) => entry.date.isSameDate(updatedEntry.date),
    );

    if (index == -1) {
      entries.add(updatedEntry);
    } else {
      entries[index] = updatedEntry;
    }

    entries.sort((a, b) => a.date.compareTo(b.date));
    state = state.copyWith(entries: entries);
    await ref.read(habitsRepositoryProvider).saveEntries(entries);
  }

  Future<void> updateWater(double liters) async {
    await updateToday(state.today.copyWith(waterLiters: liters));
  }

  Future<void> updateSleep(double hours) async {
    await updateToday(state.today.copyWith(sleepHours: hours));
  }

  Future<void> markWorkoutCompleted(bool value) async {
    await updateToday(state.today.copyWith(workoutCompleted: value));
  }

  Future<void> updateNutrition(bool value) async {
    await updateToday(state.today.copyWith(nutritionCompleted: value));
  }
}
