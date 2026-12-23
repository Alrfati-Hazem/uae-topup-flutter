import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

import '../api_constants.dart';
import '../interceptors/retry_interceptor.dart';

class DioClient {
  const DioClient._();

  static const String mockBaseUrl = 'https://api.topup.example.com/v1';

  static const Duration _connectTimeout = Duration(seconds: 15);
  static const Duration _receiveTimeout = Duration(seconds: 20);

  static BaseOptions defaultOptions({String? baseUrl}) => BaseOptions(
    baseUrl: baseUrl ?? mockBaseUrl,
    connectTimeout: _connectTimeout,
    receiveTimeout: _receiveTimeout,
    headers: {
      Headers.contentTypeHeader: Headers.jsonContentType,
      Headers.acceptHeader: Headers.jsonContentType,
    },
  );

  static Dio createDio({
    String? baseUrl,
    BaseOptions? baseOptions,
    Interceptor? authInterceptor,
    Interceptor? mockApiInterceptor,
    bool enableLogging = kDebugMode,
  }) {
    final dio = Dio(baseOptions ?? defaultOptions(baseUrl: baseUrl));

    dio.interceptors.add(buildRetryInterceptor(dio));

    if (authInterceptor != null) {
      dio.interceptors.add(authInterceptor);
    }

    if (enableLogging) {
      dio.interceptors.add(
        TalkerDioLogger(
          settings: TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: false,
            hiddenHeaders: const {ApiHeaders.authorization},
            requestFilter: (options) => !_isSignIn(options),
            responseFilter: (response) => !_isSignIn(response.requestOptions),
            errorFilter: (error) => !_isSignIn(error.requestOptions),
          ),
        ),
      );
    }

    if (mockApiInterceptor != null) {
      dio.interceptors.add(mockApiInterceptor);
    }

    return dio;
  }

  static bool _isSignIn(RequestOptions options) =>
      options.path == ApiEndpoints.login;
}
