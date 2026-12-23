import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/network/interceptors/retry_interceptor.dart';

class _FlakyBackend extends Interceptor {
  int failures;
  int calls = 0;

  _FlakyBackend(this.failures);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    calls++;
    if (failures > 0) {
      failures--;
      return handler.reject(
        DioException.connectionError(requestOptions: options, reason: 'flaky'),
        true,
      );
    }
    handler.resolve(Response(requestOptions: options, statusCode: 200));
  }
}

void main() {
  late Dio dio;
  late _FlakyBackend backend;

  void setUpDio(int failures) {
    dio = Dio(BaseOptions(baseUrl: 'https://test'));
    backend = _FlakyBackend(failures);
    dio.interceptors.addAll([
      buildRetryInterceptor(dio, baseDelay: Duration.zero),
      backend,
    ]);
  }

  test('retries a GET after transient failures', () async {
    setUpDio(2);
    final response = await dio.get<void>('/me');
    expect(response.statusCode, 200);
    expect(backend.calls, 3);
  });

  test('gives up after maxRetries', () async {
    setUpDio(5);
    await expectLater(dio.get<void>('/me'), throwsA(isA<DioException>()));
    expect(backend.calls, 3);
  });

  test('does not replay a POST without an Idempotency-Key', () async {
    setUpDio(1);
    await expectLater(dio.post<void>('/top-ups'), throwsA(isA<DioException>()));
    expect(backend.calls, 1);
  });

  test('replays a POST that carries an Idempotency-Key', () async {
    setUpDio(1);
    final response = await dio.post<void>(
      '/top-ups',
      options: Options(headers: {'Idempotency-Key': 'abc'}),
    );
    expect(response.statusCode, 200);
    expect(backend.calls, 2);
  });
}
