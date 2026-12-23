import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';

import '../../errors/top_up_errors.dart';
import 'fake_top_up_server.dart';
import 'network_simulator.dart';

class MockApiInterceptor extends Interceptor {
  final FakeTopUpServer _server;
  final NetworkSimulator _simulator;
  final Random _random;

  MockApiInterceptor(this._server, this._simulator, {Random? random})
    : _random = random ?? Random();

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (_simulator.latency > Duration.zero) {
      await Future<void>.delayed(_simulator.latency);
    }

    if (_simulator.isOffline) {
      return handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'Simulated: device is offline',
        ),
        true,
      );
    }

    if (_simulator.failureRate > 0 &&
        _random.nextDouble() < _simulator.failureRate) {
      return handler.reject(
        _badResponse(
          options,
          MockResponse.error(
            503,
            TopUpErrorCodes.serviceUnavailable,
            'Simulated: service unavailable',
          ),
        ),
        true,
      );
    }

    final result = _server.handle(
      MockRequest(
        method: options.method,
        path: options.path,
        query: options.queryParameters,
        body: options.data,
        headers: options.headers,
      ),
    );

    if (!result.isSuccessful) {
      return handler.reject(_badResponse(options, result), true);
    }
    handler.resolve(_toResponse(options, result), true);
  }

  Response<dynamic> _toResponse(RequestOptions options, MockResponse result) =>
      Response<dynamic>(
        requestOptions: options,
        statusCode: result.statusCode,
        data: jsonDecode(jsonEncode(result.body)),
      );

  DioException _badResponse(RequestOptions options, MockResponse result) =>
      DioException.badResponse(
        statusCode: result.statusCode,
        requestOptions: options,
        response: _toResponse(options, result),
      );
}
