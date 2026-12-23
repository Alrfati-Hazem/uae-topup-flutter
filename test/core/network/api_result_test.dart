import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/errors/top_up_errors.dart';
import 'package:uae_topup/core/network/api_response.dart';
import 'package:uae_topup/core/network/api_result.dart';
import 'package:uae_topup/gen/translations/locale_keys.g.dart';

void main() {
  final options = RequestOptions(path: '/top-ups');

  DioException badResponse(int status, Object? body) =>
      DioException.badResponse(
        statusCode: status,
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: status,
          data: body,
        ),
      );

  group('apiHandler', () {
    test('wraps data and total count on success', () async {
      final result = await apiHandler(
        () async => ApiResponse(data: [1, 2], totalCount: 10),
      );
      final success = result as ApiSuccess<List<int>>;
      expect(success.response.data, [1, 2]);
      expect(success.response.meta?.totalCount, 10);
      expect(success.response.isFromCache, isFalse);
    });

    test('never throws: unexpected errors become a generic failure', () async {
      final result = await apiHandler<int>(() => throw StateError('boom'));
      expect(result, const ApiResult<int>.failure(AppBaseError.unknown()));
    });
  });

  group('extractError', () {
    test('connection errors are network errors', () {
      final error = extractError(
        DioException.connectionError(requestOptions: options, reason: 'x'),
      );
      expect(error.type, AppErrorType.network);
      expect(error.isConnectivityIssue, isTrue);
    });

    test('timeouts are timeout errors', () {
      for (final type in [
        DioExceptionType.connectionTimeout,
        DioExceptionType.receiveTimeout,
        DioExceptionType.sendTimeout,
      ]) {
        expect(
          extractError(DioException(requestOptions: options, type: type)).type,
          AppErrorType.timeout,
        );
      }
    });

    test('cancelled requests are silent', () {
      final error = extractError(
        DioException(requestOptions: options, type: DioExceptionType.cancel),
      );
      expect(error.isSilent, isTrue);
    });

    test('known backend codes map to localized messages', () {
      final error = extractError(
        badResponse(422, {
          'errors': [
            {
              'code': TopUpErrorCodes.insufficientBalance,
              'message': 'raw server text',
            },
          ],
        }),
      );
      expect(error.type, AppErrorType.validation);
      expect(error.codeBE, TopUpErrorCodes.insufficientBalance);
      expect(error.message, LocaleKeys.errors_codes_insufficientBalance);
      expect(error.isServerMessage, isFalse);
    });

    test('unknown 4xx codes fall back to the server message', () {
      final error = extractError(
        badResponse(400, {
          'errors': [
            {'code': 'SOMETHING_NEW', 'message': 'Readable server message'},
          ],
        }),
      );
      expect(error.message, 'Readable server message');
      expect(error.isServerMessage, isTrue);
    });

    test('5xx without a known code is a generic server error', () {
      final error = extractError(badResponse(500, '<html>oops</html>'));
      expect(error.type, AppErrorType.server);
      expect(error.statusCode, 500);
      expect(error.message, LocaleKeys.errors_general_message);
    });
  });
}
