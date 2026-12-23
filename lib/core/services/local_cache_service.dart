import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

abstract class LocalCacheService {
  Object? readJson(String key);

  Future<void> writeJson(String key, Object? json);

  Future<void> remove(String key);

  Future<void> clear();
}

@LazySingleton(as: LocalCacheService)
class SharedPreferencesCacheService implements LocalCacheService {
  final SharedPreferencesWithCache _preferences;

  SharedPreferencesCacheService(this._preferences);

  @override
  Object? readJson(String key) {
    final raw = _preferences.getString(key);
    if (raw == null) return null;
    try {
      return jsonDecode(raw);
    } on FormatException {
      return null;
    }
  }

  @override
  Future<void> writeJson(String key, Object? json) =>
      _preferences.setString(key, jsonEncode(json));

  @override
  Future<void> remove(String key) => _preferences.remove(key);

  @override
  Future<void> clear() async {
    final keys = _preferences.keys.where((k) => k.startsWith(CacheKeys.prefix));
    for (final key in keys.toList()) {
      await _preferences.remove(key);
    }
  }
}
