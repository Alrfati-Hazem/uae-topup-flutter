import '../di/injection.dart';
import '../services/error_handler_service.dart';
import 'api_response.dart';
import 'api_result.dart';

Future<ApiResult<T>> fetchWithCacheFallback<T>({
  required Future<ApiResult<T>> Function() fetch,
  required Future<void> Function(T data) save,
  required T? Function() readCache,
}) async {
  final result = await fetch();

  switch (result) {
    case ApiSuccess(:final response):
      await _safely(() => save(response.data));
      return result;
    case ApiFailure(:final error):
      if (!error.isConnectivityIssue) return result;
      final cached = _readSafely(readCache);
      if (cached == null) return result;
      return ApiResult.success(BaseResponse(data: cached, isFromCache: true));
  }
}

Future<void> _safely(Future<void> Function() action) async {
  try {
    await action();
  } catch (error, stackTrace) {
    _log(error, stackTrace);
  }
}

T? _readSafely<T>(T? Function() read) {
  try {
    return read();
  } catch (error, stackTrace) {
    _log(error, stackTrace);
    return null;
  }
}

void _log(Object error, StackTrace stackTrace) {
  if (!getIt.isRegistered<ErrorHandlerService>()) return;
  getIt<ErrorHandlerService>().handleError(
    error,
    stackTrace: stackTrace,
    context: const ErrorContext(feature: 'cache', action: 'fallback'),
  );
}
