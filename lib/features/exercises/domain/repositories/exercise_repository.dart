import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/exercises/domain/entities/exercise.dart';

abstract interface class ExerciseRepository {
  Future<Result<List<Exercise>>> getExercises();
  Future<Result<Exercise?>> getExerciseById(String id);
  Future<Result<void>> toggleFavorite(String id);
}
