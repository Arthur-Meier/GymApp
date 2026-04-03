import 'package:flutter_test/flutter_test.dart';

import 'package:gym_app/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:gym_app/features/auth/data/repositories/local_auth_repository.dart';
import 'package:gym_app/features/auth/domain/entities/user_registration_input.dart';

import '../../helpers/fake_key_value_store.dart';

void main() {
  group('LocalAuthRepository', () {
    test('registers and authenticates a new user with persisted session', () async {
      final store = FakeKeyValueStore();
      final repository = LocalAuthRepository(AuthLocalDataSource(store));

      final registerResult = await repository.register(
        const UserRegistrationInput(
          firstName: 'Ana',
          lastName: 'Silva',
          email: 'ana@example.com',
          password: '123456',
        ),
      );

      expect(registerResult.isSuccess, isTrue);

      final currentUser = await repository.getCurrentUser();
      expect(currentUser.when(success: (user) => user?.email, failure: (_) => null),
          'ana@example.com');

      await repository.signOut();

      final signInResult = await repository.signIn(
        email: 'ana@example.com',
        password: '123456',
      );

      expect(signInResult.isSuccess, isTrue);
      expect(signInResult.when(success: (user) => user.firstName, failure: (_) => ''),
          'Ana');
    });
  });
}
