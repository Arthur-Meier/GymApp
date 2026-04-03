import 'package:gym_app/core/errors/app_failure.dart';

sealed class Result<T> {
  const Result();

  R when<R>({
    required R Function(T value) success,
    required R Function(AppFailure failure) failure,
  }) {
    final self = this;
    if (self is Success<T>) {
      return success(self.value);
    }
    return failure((self as ResultFailure<T>).error);
  }

  bool get isSuccess => this is Success<T>;
  bool get isFailure => this is ResultFailure<T>;
}

class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

class ResultFailure<T> extends Result<T> {
  const ResultFailure(this.error);

  final AppFailure error;
}
