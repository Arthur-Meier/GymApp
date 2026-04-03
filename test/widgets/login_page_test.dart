import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gym_app/core/services/analytics_service.dart';
import 'package:gym_app/core/services/app_logger.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/auth/presentation/pages/login_page.dart';

import '../helpers/fake_key_value_store.dart';

void main() {
  testWidgets('LoginPage shows main authentication controls', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(FakeKeyValueStore()),
          appLoggerProvider.overrideWithValue(ConsoleAppLogger()),
          analyticsServiceProvider.overrideWithValue(
            const NoopAnalyticsService(),
          ),
        ],
        child: const MaterialApp(
          home: LoginPage(),
        ),
      ),
    );
    await tester.pumpAndSettle(const Duration(milliseconds: 600));

    expect(find.text('Entrar'), findsOneWidget);
    expect(find.text('Esqueci minha senha'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
