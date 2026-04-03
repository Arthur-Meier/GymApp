import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract interface class KeyValueStore {
  String? getString(String key);
  bool? getBool(String key);
  Future<void> setString(String key, String value);
  Future<void> setBool(String key, bool value);
  Future<void> remove(String key);
}

final keyValueStoreProvider = Provider<KeyValueStore>(
  (_) => throw UnimplementedError('KeyValueStore provider must be overridden.'),
);
