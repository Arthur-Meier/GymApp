import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class AppLogger {
  void info(String message);
  void warning(String message);
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  });
}

final appLoggerProvider = Provider<AppLogger>(
  (_) => throw UnimplementedError('AppLogger provider must be overridden.'),
);

class ConsoleAppLogger implements AppLogger {
  @override
  void error(
    String message, {
    Object? error,
    StackTrace? stackTrace,
  }) {
    debugPrint('[ERROR] $message');
    if (error != null) {
      debugPrint(error.toString());
    }
    if (stackTrace != null) {
      debugPrint(stackTrace.toString());
    }
  }

  @override
  void info(String message) => debugPrint('[INFO] $message');

  @override
  void warning(String message) => debugPrint('[WARN] $message');
}
