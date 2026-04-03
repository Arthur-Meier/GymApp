import 'package:gym_app/features/settings/domain/entities/app_settings.dart';

class AppSettingsModel {
  const AppSettingsModel({
    this.themePreference = ThemePreference.system,
    this.measurementSystem = MeasurementSystem.metric,
    this.notificationsEnabled = true,
    this.analyticsEnabled = false,
  });

  final ThemePreference themePreference;
  final MeasurementSystem measurementSystem;
  final bool notificationsEnabled;
  final bool analyticsEnabled;

  factory AppSettingsModel.fromDomain(AppSettings settings) {
    return AppSettingsModel(
      themePreference: settings.themePreference,
      measurementSystem: settings.measurementSystem,
      notificationsEnabled: settings.notificationsEnabled,
      analyticsEnabled: settings.analyticsEnabled,
    );
  }

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) {
    return AppSettingsModel(
      themePreference:
          ThemePreference.values.byName(json['themePreference'] as String),
      measurementSystem:
          MeasurementSystem.values.byName(json['measurementSystem'] as String),
      notificationsEnabled: json['notificationsEnabled'] as bool,
      analyticsEnabled: json['analyticsEnabled'] as bool,
    );
  }

  AppSettings toDomain() {
    return AppSettings(
      themePreference: themePreference,
      measurementSystem: measurementSystem,
      notificationsEnabled: notificationsEnabled,
      analyticsEnabled: analyticsEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'themePreference': themePreference.name,
      'measurementSystem': measurementSystem.name,
      'notificationsEnabled': notificationsEnabled,
      'analyticsEnabled': analyticsEnabled,
    };
  }
}
