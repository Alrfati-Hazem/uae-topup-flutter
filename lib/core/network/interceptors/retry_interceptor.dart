import 'package:dio/dio.dart';
import 'package:dio_smart_retry/dio_smart_retry.dart';

import '../api_constants.dart';

const Set<int> _retryableStatusCodes = {502, 503, 504};

RetryInterceptor buildRetryInterceptor(
  Dio dio, {
  Duration baseDelay = const Duration(milliseconds: 400),
}) => RetryInterceptor(
  dio: dio,
  retries: 2,
  retryDelays: [baseDelay, baseDelay * 2],
  retryEvaluator: (error, _) => isRetryable(error),
);

bool isRetryable(DioException error) {
  final options = error.requestOptions;
  final isSafeToReplay =
      options.method.toUpperCase() == 'GET' ||
      options.headers.containsKey(ApiHeaders.idempotencyKey);
  if (!isSafeToReplay) return false;

  return switch (error.type) {
    DioExceptionType.connectionError ||
    DioExceptionType.connectionTimeout ||
    DioExceptionType.receiveTimeout => true,
    DioExceptionType.badResponse => _retryableStatusCodes.contains(
      error.response?.statusCode,
    ),
    _ => false,
  };
}
