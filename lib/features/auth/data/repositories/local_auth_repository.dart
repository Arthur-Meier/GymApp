import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/errors/app_failure.dart';
import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:gym_app/features/auth/data/models/user_profile_model.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/domain/entities/user_registration_input.dart';
import 'package:gym_app/features/auth/domain/repositories/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => LocalAuthRepository(ref.watch(authLocalDataSourceProvider)),
);

class LocalAuthRepository implements AuthRepository {
  const LocalAuthRepository(this._localDataSource);

  final AuthLocalDataSource _localDataSource;

  @override
  Future<Result<UserProfile?>> getCurrentUser() async {
    final user = await _localDataSource.getCurrentUser();
    return Success(user?.toDomain());
  }

  @override
  Future<Result<UserProfile>> register(UserRegistrationInput input) async {
    final users = await _localDataSource.getUsers();
    final alreadyExists = users.any(
      (user) => user.email.toLowerCase() == input.email.toLowerCase().trim(),
    );

    if (alreadyExists) {
      return ResultFailure(
        AppFailure.validation('Já existe uma conta cadastrada com esse e-mail.'),
      );
    }

    final user = UserProfileModel(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      firstName: input.firstName.trim(),
      lastName: input.lastName.trim(),
      email: input.email.trim().toLowerCase(),
      password: input.password.trim(),
    );

    await _localDataSource.upsertUser(user);
    await _localDataSource.saveSession(user.id);

    return Success(user.toDomain());
  }

  @override
  Future<Result<void>> sendPasswordRecovery(String email) async {
    final users = await _localDataSource.getUsers();
    final exists = users.any(
      (user) => user.email.toLowerCase() == email.toLowerCase().trim(),
    );

    if (!exists) {
      return ResultFailure(
        AppFailure.validation('Nenhuma conta foi encontrada para esse e-mail.'),
      );
    }

    return const Success(null);
  }

  @override
  Future<Result<UserProfile>> signIn({
    required String email,
    required String password,
  }) async {
    final users = await _localDataSource.getUsers();
    final matchingUsers = users.where(
      (item) =>
          item.email.toLowerCase() == email.toLowerCase().trim() &&
          item.password == password.trim(),
    );

    if (matchingUsers.isEmpty) {
      return ResultFailure(
        AppFailure.validation('E-mail ou senha inválidos.'),
      );
    }

    final selectedUser = matchingUsers.first;
    await _localDataSource.saveSession(selectedUser.id);

    return Success(selectedUser.toDomain());
  }

  @override
  Future<Result<void>> signOut() async {
    await _localDataSource.clearSession();
    return const Success(null);
  }

  @override
  Future<Result<UserProfile>> updateUser(UserProfile user) async {
    final users = await _localDataSource.getUsers();
    final currentUser = users.where((item) => item.id == user.id).firstOrNull;

    if (currentUser == null) {
      return ResultFailure(
        AppFailure.unexpected('Não foi possível encontrar a conta ativa.'),
      );
    }

    final updatedUser = currentUser.copyWith(domain: user);
    await _localDataSource.upsertUser(updatedUser);
    await _localDataSource.saveSession(user.id);

    return Success(updatedUser.toDomain());
  }
}
