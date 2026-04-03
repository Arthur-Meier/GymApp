import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class AnalyticsService {
  const AnalyticsService();

  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  });

  Future<void> logScreenView(String screenName);
}

final analyticsServiceProvider = Provider<AnalyticsService>(
  (_) => throw UnimplementedError(
    'AnalyticsService provider must be overridden.',
  ),
);

class NoopAnalyticsService implements AnalyticsService {
  const NoopAnalyticsService();

  @override
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  }) async {}

  @override
  Future<void> logScreenView(String screenName) async {}
}
