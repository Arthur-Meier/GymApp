import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/domain/repositories/auth_repository.dart';

class UpdateUserUseCase {
  const UpdateUserUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<UserProfile>> call(UserProfile user) {
    return _repository.updateUser(user);
  }
}
