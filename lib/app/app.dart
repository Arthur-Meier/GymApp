import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/app/router/app_router.dart';
import 'package:gym_app/features/settings/presentation/controllers/settings_controller.dart';
import 'package:gym_app/shared/design_system/theme/app_theme.dart';

class GymApp extends ConsumerWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsState = ref.watch(settingsControllerProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Gym App',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: settingsState.themeMode,
      routerConfig: ref.watch(appRouterProvider),
      supportedLocales: const [
        Locale('pt', 'BR'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
