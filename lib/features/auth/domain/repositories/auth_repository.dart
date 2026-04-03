import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/domain/entities/user_registration_input.dart';

abstract interface class AuthRepository {
  Future<Result<UserProfile?>> getCurrentUser();

  Future<Result<UserProfile>> signIn({
    required String email,
    required String password,
  });

  Future<Result<UserProfile>> register(UserRegistrationInput input);

  Future<Result<void>> sendPasswordRecovery(String email);

  Future<Result<UserProfile>> updateUser(UserProfile user);

  Future<Result<void>> signOut();
}
