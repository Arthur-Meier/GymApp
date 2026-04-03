import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/exercises/data/datasources/exercise_local_data_source.dart';
import 'package:gym_app/features/exercises/data/models/exercise_model.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';
import 'package:gym_app/features/exercises/domain/repositories/exercise_repository.dart';

final exerciseRepositoryProvider = Provider<ExerciseRepository>(
  (ref) => LocalExerciseRepository(ref.watch(exerciseLocalDataSourceProvider)),
);

class LocalExerciseRepository implements ExerciseRepository {
  const LocalExerciseRepository(this._localDataSource);

  final ExerciseLocalDataSource _localDataSource;

  @override
  Future<Result<Exercise?>> getExerciseById(String id) async {
    final exercises = await _localDataSource.getExercises();
    final exercise = exercises
        .where((item) => item.id == id)
        .firstOrNull
        ?.toDomain();

    return Success(exercise);
  }

  @override
  Future<Result<List<Exercise>>> getExercises() async {
    final exercises = await _localDataSource.getExercises();
    return Success(exercises.map((item) => item.toDomain()).toList());
  }

  @override
  Future<Result<void>> toggleFavorite(String id) async {
    final exercises = await _localDataSource.getExercises();
    final updated = exercises.map((item) {
      if (item.id != id) {
        return item;
      }

      return ExerciseModel.fromDomain(
        item.toDomain().copyWith(isFavorite: !item.isFavorite),
      );
    }).toList();

    await _localDataSource.saveExercises(updated);
    return const Success(null);
  }
}
