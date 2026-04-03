import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/settings/domain/entities/app_settings.dart';

abstract interface class SettingsRepository {
  Future<Result<AppSettings>> getSettings();
  Future<Result<AppSettings>> saveSettings(AppSettings settings);
}
