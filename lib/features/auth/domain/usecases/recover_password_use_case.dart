import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/auth/domain/repositories/auth_repository.dart';

class RecoverPasswordUseCase {
  const RecoverPasswordUseCase(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call(String email) {
    return _repository.sendPasswordRecovery(email);
  }
}
