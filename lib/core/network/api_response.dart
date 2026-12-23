import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable(
  createToJson: false,
  genericArgumentFactories: true,
  fieldRename: FieldRename.snake,
)
class ApiResponse<T> {
  final T data;
  final int? totalCount;

  ApiResponse({required this.data, this.totalCount});

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);
}

class BaseResponse<T> {
  final T data;
  final MetaData? meta;

  final bool isFromCache;

  const BaseResponse({
    required this.data,
    this.meta,
    this.isFromCache = false,
  });
}

class MetaData {
  final int? totalCount;

  const MetaData({this.totalCount});
}
