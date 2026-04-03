import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/domain/entities/user_registration_input.dart';
import 'package:gym_app/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  const RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<UserProfile>> call(UserRegistrationInput input) {
    return _repository.register(input);
  }
}
