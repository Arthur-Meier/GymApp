import 'package:equatable/equatable.dart';

enum ThemePreference {
  system,
  light,
  dark,
}

enum MeasurementSystem {
  metric,
  imperial,
}

extension ThemePreferenceX on ThemePreference {
  String get label => switch (this) {
        ThemePreference.system => 'Seguir sistema',
        ThemePreference.light => 'Claro',
        ThemePreference.dark => 'Escuro',
      };
}

extension MeasurementSystemX on MeasurementSystem {
  String get label => switch (this) {
        MeasurementSystem.metric => 'Métrico',
        MeasurementSystem.imperial => 'Imperial',
      };
}

class AppSettings extends Equatable {
  const AppSettings({
    this.themePreference = ThemePreference.system,
    this.measurementSystem = MeasurementSystem.metric,
    this.notificationsEnabled = true,
    this.analyticsEnabled = false,
  });

  final ThemePreference themePreference;
  final MeasurementSystem measurementSystem;
  final bool notificationsEnabled;
  final bool analyticsEnabled;

  AppSettings copyWith({
    ThemePreference? themePreference,
    MeasurementSystem? measurementSystem,
    bool? notificationsEnabled,
    bool? analyticsEnabled,
  }) {
    return AppSettings(
      themePreference: themePreference ?? this.themePreference,
      measurementSystem: measurementSystem ?? this.measurementSystem,
      notificationsEnabled:
          notificationsEnabled ?? this.notificationsEnabled,
      analyticsEnabled: analyticsEnabled ?? this.analyticsEnabled,
    );
  }

  @override
  List<Object?> get props => [
        themePreference,
        measurementSystem,
        notificationsEnabled,
        analyticsEnabled,
      ];
}
