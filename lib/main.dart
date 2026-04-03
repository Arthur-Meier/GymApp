import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/app/app.dart';
import 'package:gym_app/core/services/analytics_service.dart';
import 'package:gym_app/core/services/app_logger.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/core/storage/shared_preferences_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final preferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        keyValueStoreProvider.overrideWithValue(
          SharedPreferencesStore(preferences),
        ),
        appLoggerProvider.overrideWithValue(ConsoleAppLogger()),
        analyticsServiceProvider.overrideWithValue(
          const NoopAnalyticsService(),
        ),
      ],
      child: const GymApp(),
    ),
  );
}
