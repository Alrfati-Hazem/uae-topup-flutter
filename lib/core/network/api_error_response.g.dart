// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_error_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ApiErrorResponse _$ApiErrorResponseFromJson(Map<String, dynamic> json) =>
    ApiErrorResponse(
      code: json['code'] as String?,
      message: json['message'] as String?,
      detail: ApiErrorResponse._detailFromJson(json['detail']),
    );
