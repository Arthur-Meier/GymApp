import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/progress/data/repositories/local_progress_repository.dart';
import 'package:gym_app/features/progress/domain/entities/body_measurement_entry.dart';
import 'package:gym_app/features/progress/domain/entities/weight_entry.dart';

final progressControllerProvider =
    NotifierProvider<ProgressController, ProgressState>(
  ProgressController.new,
);

class ProgressState extends Equatable {
  const ProgressState({
    this.weightEntries = const [],
    this.measurementEntries = const [],
    this.isLoading = true,
  });

  final List<WeightEntry> weightEntries;
  final List<BodyMeasurementEntry> measurementEntries;
  final bool isLoading;

  WeightEntry? get latestWeight =>
      weightEntries.isEmpty ? null : weightEntries.last;

  BodyMeasurementEntry? get latestMeasurement =>
      measurementEntries.isEmpty ? null : measurementEntries.last;

  double get weightDelta {
    if (weightEntries.length < 2) {
      return 0;
    }
    return weightEntries.last.weightKg - weightEntries.first.weightKg;
  }

  ProgressState copyWith({
    List<WeightEntry>? weightEntries,
    List<BodyMeasurementEntry>? measurementEntries,
    bool? isLoading,
  }) {
    return ProgressState(
      weightEntries: weightEntries ?? this.weightEntries,
      measurementEntries: measurementEntries ?? this.measurementEntries,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [weightEntries, measurementEntries, isLoading];
}

class ProgressController extends Notifier<ProgressState> {
  @override
  ProgressState build() {
    unawaited(_load());
    return const ProgressState();
  }

  Future<void> _load() async {
    final repository = ref.read(progressRepositoryProvider);
    final weightsResult = await repository.getWeightEntries();
    final measurementsResult = await repository.getMeasurementEntries();

    state = state.copyWith(
      weightEntries: weightsResult.when(
        success: (data) => data..sort((a, b) => a.date.compareTo(b.date)),
        failure: (_) => const [],
      ),
      measurementEntries: measurementsResult.when(
        success: (data) => data..sort((a, b) => a.date.compareTo(b.date)),
        failure: (_) => const [],
      ),
      isLoading: false,
    );
  }

  Future<void> addWeight(double weightKg) async {
    final entry = WeightEntry(
      id: 'weight-${DateTime.now().millisecondsSinceEpoch}',
      date: DateTime.now(),
      weightKg: weightKg,
    );

    await ref.read(progressRepositoryProvider).addWeightEntry(entry);
    state = state.copyWith(
      weightEntries: [...state.weightEntries, entry]
        ..sort((a, b) => a.date.compareTo(b.date)),
    );
  }

  Future<void> addMeasurement({
    required double waistCm,
    required double chestCm,
    required double hipsCm,
    required double bodyFatPercentage,
  }) async {
    final entry = BodyMeasurementEntry(
      id: 'measurement-${DateTime.now().millisecondsSinceEpoch}',
      date: DateTime.now(),
      waistCm: waistCm,
      chestCm: chestCm,
      hipsCm: hipsCm,
      bodyFatPercentage: bodyFatPercentage,
    );

    await ref.read(progressRepositoryProvider).addMeasurementEntry(entry);
    state = state.copyWith(
      measurementEntries: [...state.measurementEntries, entry]
        ..sort((a, b) => a.date.compareTo(b.date)),
    );
  }
}
