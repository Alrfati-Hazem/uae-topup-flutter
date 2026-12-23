import 'dart:convert';

import 'package:uae_topup/core/services/auth_session.dart';
import 'package:uae_topup/core/services/local_cache_service.dart';

class InMemoryCacheService implements LocalCacheService {
  final Map<String, String> store = {};

  @override
  Object? readJson(String key) {
    final raw = store[key];
    return raw == null ? null : jsonDecode(raw);
  }

  @override
  Future<void> writeJson(String key, Object? json) async {
    store[key] = jsonEncode(json);
  }

  @override
  Future<void> remove(String key) async {
    store.remove(key);
  }

  @override
  Future<void> clear() async => store.clear();
}

class InMemorySessionStorage implements SessionStorage {
  String? token;

  InMemorySessionStorage([this.token]);

  @override
  Future<String?> readToken() async => token;

  @override
  Future<void> writeToken(String value) async => token = value;

  @override
  Future<void> deleteToken() async => token = null;
}
