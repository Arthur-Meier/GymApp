import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/errors/app_failure.dart';
import 'package:gym_app/features/auth/data/repositories/local_auth_repository.dart';
import 'package:gym_app/features/auth/domain/entities/user_profile.dart';
import 'package:gym_app/features/auth/domain/entities/user_registration_input.dart';
import 'package:gym_app/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:gym_app/features/auth/domain/usecases/recover_password_use_case.dart';
import 'package:gym_app/features/auth/domain/usecases/register_use_case.dart';
import 'package:gym_app/features/auth/domain/usecases/sign_in_use_case.dart';
import 'package:gym_app/features/auth/domain/usecases/sign_out_use_case.dart';
import 'package:gym_app/features/auth/domain/usecases/update_user_use_case.dart';

final sessionControllerProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);

class SessionState extends Equatable {
  const SessionState({
    this.user,
    this.isInitializing = true,
    this.isSubmitting = false,
  });

  final UserProfile? user;
  final bool isInitializing;
  final bool isSubmitting;

  bool get isAuthenticated => user != null;
  bool get needsOnboarding => user != null && !user!.onboardingCompleted;

  static const _sentinel = Object();

  SessionState copyWith({
    Object? user = _sentinel,
    bool? isInitializing,
    bool? isSubmitting,
  }) {
    return SessionState(
      user: user == _sentinel ? this.user : user as UserProfile?,
      isInitializing: isInitializing ?? this.isInitializing,
      isSubmitting: isSubmitting ?? this.isSubmitting,
    );
  }

  @override
  List<Object?> get props => [user, isInitializing, isSubmitting];
}

class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    unawaited(_initialize());
    return const SessionState();
  }

  GetCurrentUserUseCase get _getCurrentUserUseCase =>
      GetCurrentUserUseCase(ref.read(authRepositoryProvider));

  SignInUseCase get _signInUseCase =>
      SignInUseCase(ref.read(authRepositoryProvider));

  RegisterUseCase get _registerUseCase =>
      RegisterUseCase(ref.read(authRepositoryProvider));

  RecoverPasswordUseCase get _recoverPasswordUseCase =>
      RecoverPasswordUseCase(ref.read(authRepositoryProvider));

  SignOutUseCase get _signOutUseCase =>
      SignOutUseCase(ref.read(authRepositoryProvider));

  UpdateUserUseCase get _updateUserUseCase =>
      UpdateUserUseCase(ref.read(authRepositoryProvider));

  Future<void> _initialize() async {
    final result = await _getCurrentUserUseCase();

    result.when(
      success: (user) {
        state = state.copyWith(
          user: user,
          isInitializing: false,
        );
      },
      failure: (_) {
        state = state.copyWith(
          user: null,
          isInitializing: false,
        );
      },
    );
  }

  Future<AppFailure?> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isSubmitting: true);
    final result = await _signInUseCase(
      email: email,
      password: password,
    );

    return result.when(
      success: (user) {
        state = state.copyWith(
          user: user,
          isSubmitting: false,
        );
        return null;
      },
      failure: (failure) {
        state = state.copyWith(isSubmitting: false);
        return failure;
      },
    );
  }

  Future<AppFailure?> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isSubmitting: true);
    final result = await _registerUseCase(
      UserRegistrationInput(
        firstName: firstName,
        lastName: lastName,
        email: email,
        password: password,
      ),
    );

    return result.when(
      success: (user) {
        state = state.copyWith(
          user: user,
          isSubmitting: false,
        );
        return null;
      },
      failure: (failure) {
        state = state.copyWith(isSubmitting: false);
        return failure;
      },
    );
  }

  Future<AppFailure?> recoverPassword(String email) async {
    state = state.copyWith(isSubmitting: true);
    final result = await _recoverPasswordUseCase(email);

    return result.when(
      success: (_) {
        state = state.copyWith(isSubmitting: false);
        return null;
      },
      failure: (failure) {
        state = state.copyWith(isSubmitting: false);
        return failure;
      },
    );
  }

  Future<void> signOut() async {
    state = state.copyWith(isSubmitting: true);
    await _signOutUseCase();
    state = state.copyWith(
      user: null,
      isSubmitting: false,
    );
  }

  Future<AppFailure?> updateProfile(UserProfile user) async {
    state = state.copyWith(isSubmitting: true);
    final result = await _updateUserUseCase(user);

    return result.when(
      success: (updatedUser) {
        state = state.copyWith(
          user: updatedUser,
          isSubmitting: false,
        );
        return null;
      },
      failure: (failure) {
        state = state.copyWith(isSubmitting: false);
        return failure;
      },
    );
  }
}
