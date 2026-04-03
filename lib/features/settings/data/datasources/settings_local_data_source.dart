import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gym_app/core/constants/app_storage_keys.dart';
import 'package:gym_app/core/storage/key_value_store.dart';
import 'package:gym_app/features/settings/data/models/app_settings_model.dart';

final settingsLocalDataSourceProvider = Provider<SettingsLocalDataSource>(
  (ref) => SettingsLocalDataSource(ref.watch(keyValueStoreProvider)),
);

class SettingsLocalDataSource {
  const SettingsLocalDataSource(this._store);

  final KeyValueStore _store;

  Future<AppSettingsModel> getSettings() async {
    final raw = _store.getString(AppStorageKeys.appSettings);
    if (raw == null) {
      return const AppSettingsModel();
    }

    return AppSettingsModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveSettings(AppSettingsModel model) async {
    await _store.setString(
      AppStorageKeys.appSettings,
      jsonEncode(model.toJson()),
    );
  }
}
