import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/features/settings/data/repositories/local_settings_repository.dart';
import 'package:gym_app/features/settings/domain/entities/app_settings.dart';

final settingsControllerProvider =
    NotifierProvider<SettingsController, AppSettingsState>(
  SettingsController.new,
);

class AppSettingsState extends Equatable {
  const AppSettingsState({
    this.settings = const AppSettings(),
    this.isLoading = true,
  });

  final AppSettings settings;
  final bool isLoading;

  ThemeMode get themeMode => switch (settings.themePreference) {
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
        ThemePreference.system => ThemeMode.system,
      };

  AppSettingsState copyWith({
    AppSettings? settings,
    bool? isLoading,
  }) {
    return AppSettingsState(
      settings: settings ?? this.settings,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [settings, isLoading];
}

class SettingsController extends Notifier<AppSettingsState> {
  @override
  AppSettingsState build() {
    unawaited(_loadSettings());
    return const AppSettingsState();
  }

  Future<void> _loadSettings() async {
    final result = await ref.read(settingsRepositoryProvider).getSettings();
    result.when(
      success: (settings) {
        state = state.copyWith(
          settings: settings,
          isLoading: false,
        );
      },
      failure: (_) {
        state = state.copyWith(isLoading: false);
      },
    );
  }

  Future<void> updateSettings(AppSettings settings) async {
    state = state.copyWith(settings: settings);
    await ref.read(settingsRepositoryProvider).saveSettings(settings);
  }

  Future<void> updateThemePreference(ThemePreference value) async {
    await updateSettings(state.settings.copyWith(themePreference: value));
  }

  Future<void> updateMeasurementSystem(MeasurementSystem value) async {
    await updateSettings(state.settings.copyWith(measurementSystem: value));
  }

  Future<void> updateNotifications(bool value) async {
    await updateSettings(state.settings.copyWith(notificationsEnabled: value));
  }

  Future<void> updateAnalytics(bool value) async {
    await updateSettings(state.settings.copyWith(analyticsEnabled: value));
  }
}
