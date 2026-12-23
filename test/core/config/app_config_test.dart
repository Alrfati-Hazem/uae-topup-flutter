import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/config/app_config.dart';

void main() {
  test('uses the mock API when BASE_URL is missing or blank', () {
    for (final env in [
      <String, String>{},
      {'BASE_URL': ''},
      {'BASE_URL': '  '},
    ]) {
      final config = AppConfig.fromEnv(env);

      expect(config.baseUrl, isNull);
      expect(config.usesMockApi, isTrue);
    }
  });

  test('uses BASE_URL when it is set', () {
    final config = AppConfig.fromEnv({
      'BASE_URL': ' https://api.example.com/v1 ',
    });

    expect(config.baseUrl, 'https://api.example.com/v1');
    expect(config.usesMockApi, isFalse);
  });

  test('accepts a plain http URL for local servers', () {
    final config = AppConfig.fromEnv({'BASE_URL': 'http://10.0.2.2:8080'});

    expect(config.baseUrl, 'http://10.0.2.2:8080');
  });

  test('rejects a BASE_URL that is not an absolute http(s) URL', () {
    for (final value in [
      'api.example.com/v1',
      '/v1',
      'ftp://api.example.com',
      'https://',
      'http://[::1',
    ]) {
      expect(
        () => AppConfig.fromEnv({'BASE_URL': value}),
        throwsFormatException,
        reason: value,
      );
    }
  });
}
