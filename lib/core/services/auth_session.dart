import 'dart:async';

import 'package:flutter/services.dart' show PlatformException;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';

import '../di/injection.dart';
import 'error_handler_service.dart';

abstract class SessionStorage {
  Future<String?> readToken();

  Future<void> writeToken(String token);

  Future<void> deleteToken();
}

@LazySingleton(as: SessionStorage)
class SecureSessionStorage implements SessionStorage {
  final FlutterSecureStorage _storage;

  SecureSessionStorage(this._storage);

  static const String _tokenKey = 'auth.access_token';

  @override
  Future<String?> readToken() async {
    try {
      return await _storage.read(key: _tokenKey);
    } on PlatformException catch (error, stackTrace) {
      _log(error, stackTrace, 'read');
      return null;
    }
  }

  @override
  Future<void> writeToken(String token) async {
    try {
      await _storage.write(key: _tokenKey, value: token);
    } on PlatformException catch (error, stackTrace) {
      _log(error, stackTrace, 'write');
    }
  }

  @override
  Future<void> deleteToken() async {
    try {
      await _storage.delete(key: _tokenKey);
    } on PlatformException catch (error, stackTrace) {
      _log(error, stackTrace, 'delete');
    }
  }

  void _log(Object error, StackTrace stackTrace, String action) {
    if (!getIt.isRegistered<ErrorHandlerService>()) return;
    getIt<ErrorHandlerService>().handleError(
      error,
      stackTrace: stackTrace,
      context: ErrorContext(feature: 'session', action: action),
    );
  }
}

class AuthSession {
  final SessionStorage _storage;
  final StreamController<bool> _changes = StreamController<bool>.broadcast();
  final StreamController<void> _expired = StreamController<void>.broadcast();
  String? _token;

  AuthSession(this._storage, {String? token}) : _token = token;

  static Future<AuthSession> restore(SessionStorage storage) async =>
      AuthSession(storage, token: await storage.readToken());

  String? get token => _token;

  bool get isSignedIn => _token != null;

  Stream<bool> get changes => _changes.stream;

  Stream<void> get expired => _expired.stream;

  Future<void> start(String token) async {
    _token = token;
    await _storage.writeToken(token);
    _changes.add(true);
  }

  Future<void> end() async {
    _token = null;
    await _storage.deleteToken();
    _changes.add(false);
  }

  void expire() {
    if (_token == null) return;
    _expired.add(null);
  }
}
