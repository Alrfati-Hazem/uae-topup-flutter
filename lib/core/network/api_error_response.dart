import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

part 'api_error_response.g.dart';

@JsonSerializable(createToJson: false)
class ApiErrorResponse {
  final String? code;
  final String? message;
  @JsonKey(fromJson: _detailFromJson)
  final String? detail;

  ApiErrorResponse({this.code, this.message, this.detail});

  factory ApiErrorResponse.fromJson(Map<String, dynamic> json) =>
      _$ApiErrorResponseFromJson(json);

  static String? _detailFromJson(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is Map || value is List) return jsonEncode(value);
    return value.toString();
  }
}
