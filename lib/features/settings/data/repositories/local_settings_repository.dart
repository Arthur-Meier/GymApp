import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/utils/result.dart';
import 'package:gym_app/features/settings/data/datasources/settings_local_data_source.dart';
import 'package:gym_app/features/settings/data/models/app_settings_model.dart';
import 'package:gym_app/features/settings/domain/entities/app_settings.dart';
import 'package:gym_app/features/settings/domain/repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => LocalSettingsRepository(ref.watch(settingsLocalDataSourceProvider)),
);

class LocalSettingsRepository implements SettingsRepository {
  const LocalSettingsRepository(this._localDataSource);

  final SettingsLocalDataSource _localDataSource;

  @override
  Future<Result<AppSettings>> getSettings() async {
    final settings = await _localDataSource.getSettings();
    return Success(settings.toDomain());
  }

  @override
  Future<Result<AppSettings>> saveSettings(AppSettings settings) async {
    final model = AppSettingsModel.fromDomain(settings);
    await _localDataSource.saveSettings(model);
    return Success(model.toDomain());
  }
}
