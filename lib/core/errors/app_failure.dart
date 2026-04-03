import 'package:equatable/equatable.dart';

enum FailureType {
  network,
  timeout,
  unauthorized,
  validation,
  empty,
  unexpected,
}

class AppFailure extends Equatable {
  const AppFailure({
    required this.type,
    required this.message,
  });

  final FailureType type;
  final String message;

  factory AppFailure.network([String? message]) {
    return AppFailure(
      type: FailureType.network,
      message: message ?? 'Não foi possível completar a requisição.',
    );
  }

  factory AppFailure.timeout([String? message]) {
    return AppFailure(
      type: FailureType.timeout,
      message: message ?? 'A operação demorou mais do que o esperado.',
    );
  }

  factory AppFailure.unauthorized([String? message]) {
    return AppFailure(
      type: FailureType.unauthorized,
      message: message ?? 'Sua sessão expirou. Faça login novamente.',
    );
  }

  factory AppFailure.validation([String? message]) {
    return AppFailure(
      type: FailureType.validation,
      message: message ?? 'Alguns dados precisam ser corrigidos.',
    );
  }

  factory AppFailure.empty([String? message]) {
    return AppFailure(
      type: FailureType.empty,
      message: message ?? 'Nenhum dado disponível no momento.',
    );
  }

  factory AppFailure.unexpected([String? message]) {
    return AppFailure(
      type: FailureType.unexpected,
      message: message ?? 'Algo saiu do esperado. Tente novamente.',
    );
  }

  @override
  List<Object?> get props => [type, message];
}
