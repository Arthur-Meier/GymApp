import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/exercises/data/repositories/local_exercise_repository.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';

final exercisesControllerProvider =
    NotifierProvider<ExercisesController, ExercisesState>(
  ExercisesController.new,
);

class ExercisesState extends Equatable {
  const ExercisesState({
    this.exercises = const [],
    this.query = '',
    this.selectedMuscleGroup,
    this.selectedEquipment,
    this.isLoading = true,
  });

  final List<Exercise> exercises;
  final String query;
  final MuscleGroup? selectedMuscleGroup;
  final EquipmentType? selectedEquipment;
  final bool isLoading;

  List<Exercise> get filteredExercises {
    return exercises.where((exercise) {
      final matchesQuery = query.trim().isEmpty ||
          exercise.name.toLowerCase().contains(query.toLowerCase().trim());
      final matchesMuscle = selectedMuscleGroup == null ||
          exercise.primaryMuscleGroup == selectedMuscleGroup;
      final matchesEquipment = selectedEquipment == null ||
          exercise.requiredEquipment == selectedEquipment;

      return matchesQuery && matchesMuscle && matchesEquipment;
    }).toList();
  }

  ExercisesState copyWith({
    List<Exercise>? exercises,
    String? query,
    Object? selectedMuscleGroup = _sentinel,
    Object? selectedEquipment = _sentinel,
    bool? isLoading,
  }) {
    return ExercisesState(
      exercises: exercises ?? this.exercises,
      query: query ?? this.query,
      selectedMuscleGroup: selectedMuscleGroup == _sentinel
          ? this.selectedMuscleGroup
          : selectedMuscleGroup as MuscleGroup?,
      selectedEquipment: selectedEquipment == _sentinel
          ? this.selectedEquipment
          : selectedEquipment as EquipmentType?,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  static const _sentinel = Object();

  @override
  List<Object?> get props => [
        exercises,
        query,
        selectedMuscleGroup,
        selectedEquipment,
        isLoading,
      ];
}

class ExercisesController extends Notifier<ExercisesState> {
  @override
  ExercisesState build() {
    unawaited(_load());
    return const ExercisesState();
  }

  Future<void> _load() async {
    final result = await ref.read(exerciseRepositoryProvider).getExercises();
    state = state.copyWith(
      exercises: result.when(
        success: (data) => data,
        failure: (_) => const [],
      ),
      isLoading: false,
    );
  }

  void setQuery(String value) {
    state = state.copyWith(query: value);
  }

  void setMuscleGroup(MuscleGroup? value) {
    state = state.copyWith(selectedMuscleGroup: value);
  }

  void setEquipment(EquipmentType? value) {
    state = state.copyWith(selectedEquipment: value);
  }

  Future<void> toggleFavorite(String id) async {
    await ref.read(exerciseRepositoryProvider).toggleFavorite(id);
    state = state.copyWith(
      exercises: state.exercises.map((exercise) {
        if (exercise.id != id) {
          return exercise;
        }
        return exercise.copyWith(isFavorite: !exercise.isFavorite);
      }).toList(),
    );
  }
}
