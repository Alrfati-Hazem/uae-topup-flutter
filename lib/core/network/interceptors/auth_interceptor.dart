import 'package:dio/dio.dart';

import '../../services/auth_session.dart';
import '../api_constants.dart';

class AuthInterceptor extends Interceptor {
  final AuthSession _session;

  AuthInterceptor(this._session);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _session.token;
    if (token != null) {
      options.headers[ApiHeaders.authorization] = 'Bearer $token';
    }
    handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final wasAuthorized = err.requestOptions.headers.containsKey(
      ApiHeaders.authorization,
    );
    if (wasAuthorized && err.response?.statusCode == 401) {
      _session.expire();
    }
    handler.next(err);
  }
}
