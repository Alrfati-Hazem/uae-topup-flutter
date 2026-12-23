import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

import '../config/app_config.dart';
import '../network/clients/dio_client.dart';
import '../network/clients/top_up_client.dart';
import '../network/interceptors/auth_interceptor.dart';
import '../network/mock/mock_api_interceptor.dart';
import '../routes/app_router.dart';
import '../services/auth_session.dart';

@module
abstract class AppServiceModel {
  @lazySingleton
  AppRouter appRouter(AuthSession session) => AppRouter(session);

  @lazySingleton
  FlutterSecureStorage get secureStorage => const FlutterSecureStorage();

  @preResolve
  @singleton
  Future<AuthSession> authSession(SessionStorage storage) =>
      AuthSession.restore(storage);

  @preResolve
  @singleton
  Future<AppConfig> get appConfig => AppConfig.load();

  @lazySingleton
  Dio dio(
    AppConfig config,
    MockApiInterceptor mockApiInterceptor,
    AuthSession session,
  ) => DioClient.createDio(
    baseUrl: config.baseUrl,
    authInterceptor: AuthInterceptor(session),
    mockApiInterceptor: config.usesMockApi ? mockApiInterceptor : null,
  );

  @lazySingleton
  TopUpClient topUpClient(Dio dio) => TopUpClient(dio);

  @preResolve
  Future<SharedPreferencesWithCache> get sharedPreferences =>
      SharedPreferencesWithCache.create(
        cacheOptions: const SharedPreferencesWithCacheOptions(),
      );

  @lazySingleton
  InternetConnection get internetConnection => InternetConnection();

  @lazySingleton
  Uuid get uuid => const Uuid();
}
