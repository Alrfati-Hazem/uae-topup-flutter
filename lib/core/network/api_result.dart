import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../di/injection.dart';
import '../entities/app_base_error.dart';
import '../entities/app_error_resolver.dart';
import '../services/error_handler_service.dart';
import 'api_error_response.dart';
import 'api_response.dart';

part 'api_result.freezed.dart';

@freezed
sealed class ApiResult<T> with _$ApiResult<T> {
  const factory ApiResult.success(BaseResponse<T> response) = ApiSuccess<T>;
  const factory ApiResult.failure(AppBaseError error) = ApiFailure<T>;
}

Future<ApiResult<T>> apiHandler<T>(
  Future<ApiResponse<T>> Function() restApiCall,
) async {
  try {
    final response = await restApiCall();
    return ApiResult.success(
      BaseResponse(
        data: response.data,
        meta: response.totalCount == null
            ? null
            : MetaData(totalCount: response.totalCount),
      ),
    );
  } on DioException catch (e) {
    final error = extractError(e);
    if (!error.isSilent) {
      _logError(
        e,
        e.stackTrace,
        endpoint: '${e.requestOptions.method} ${e.requestOptions.uri}',
        responseData: e.response?.data,
      );
    }
    return ApiResult.failure(error);
  } catch (e, stackTrace) {
    _logError(e, stackTrace, responseData: 'Unexpected error in apiHandler');
    return ApiResult<T>.failure(const AppBaseError.unknown());
  }
}

AppBaseError extractError(DioException error) {
  switch (error.type) {
    case DioExceptionType.connectionError:
      return const AppBaseError.network();
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
      return const AppBaseError.timeout();
    case DioExceptionType.cancel:
      return const AppBaseError.cancelled();
    case DioExceptionType.badCertificate:
      return const AppBaseError.network();
    case DioExceptionType.badResponse:
    case DioExceptionType.unknown:
      return _extractResponseError(error);
  }
}

AppBaseError _extractResponseError(DioException error) {
  final statusCode = error.response?.statusCode;
  try {
    final responseData = error.response?.data;
    final errors = responseData is Map<String, dynamic>
        ? responseData['errors']
        : null;
    final firstError = errors is List && errors.isNotEmpty
        ? errors.first
        : null;
    final errorResponse = ApiErrorResponse.fromJson(
      firstError is Map<String, dynamic> ? firstError : const {},
    );

    return AppErrorResolver.resolve(
      statusCode: statusCode,
      codeBE: errorResponse.code,
      serverMessage: errorResponse.message,
    );
  } catch (_) {
    return AppBaseError.unknown(statusCode);
  }
}

void _logError(
  Object error,
  StackTrace? stackTrace, {
  String? endpoint,
  Object? responseData,
}) {
  if (!getIt.isRegistered<ErrorHandlerService>()) return;
  getIt<ErrorHandlerService>().handleError(
    error,
    stackTrace: stackTrace,
    context: ErrorContext(
      feature: 'api',
      action: 'apiHandler',
      additionalData: {'endpoint': endpoint, 'responseData': responseData},
    ),
  );
}
