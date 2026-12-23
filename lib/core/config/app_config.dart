import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  final String? baseUrl;

  const AppConfig({this.baseUrl});

  bool get usesMockApi => baseUrl == null;

  static Future<AppConfig> load() async {
    await dotenv.load(isOptional: true);
    return AppConfig.fromEnv(dotenv.env);
  }

  @visibleForTesting
  factory AppConfig.fromEnv(Map<String, String> env) {
    final baseUrl = env['BASE_URL']?.trim() ?? '';
    if (baseUrl.isEmpty) return const AppConfig();

    final uri = Uri.tryParse(baseUrl);
    final isHttp =
        uri != null && (uri.isScheme('https') || uri.isScheme('http'));
    if (!isHttp || uri.host.isEmpty) {
      throw FormatException(
        'BASE_URL must be an absolute http(s) URL',
        baseUrl,
      );
    }

    return AppConfig(baseUrl: baseUrl);
  }
}
