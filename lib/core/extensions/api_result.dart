import '../network/api_response.dart';
import '../network/api_result.dart';

extension ApiResultExtensions<T> on ApiResult<T> {
  ApiResult<R> mapData<R>(R Function(T data) mapper) {
    return switch (this) {
      ApiSuccess(:final response) => ApiResult.success(
        BaseResponse(
          data: mapper(response.data),
          meta: response.meta,
          isFromCache: response.isFromCache,
        ),
      ),
      ApiFailure(:final error) => ApiResult.failure(error),
    };
  }

  bool get isSuccess => this is ApiSuccess<T>;

  T? get dataOrNull => switch (this) {
    ApiSuccess(:final response) => response.data,
    ApiFailure() => null,
  };
}

extension ApiResultListExtensions<T> on ApiResult<List<T>> {
  ApiResult<List<R>> mapList<R>(R Function(T item) mapper) =>
      mapData((items) => items.map(mapper).toList(growable: false));
}
