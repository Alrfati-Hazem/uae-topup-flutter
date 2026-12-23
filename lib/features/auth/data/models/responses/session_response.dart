import 'package:json_annotation/json_annotation.dart';

import '../../../../account/data/models/responses/user_response.dart';

part 'session_response.g.dart';

@JsonSerializable(createToJson: false, fieldRename: FieldRename.snake)
class SessionResponse {
  final String? accessToken;
  final String? tokenType;
  final UserResponse? user;

  SessionResponse({this.accessToken, this.tokenType, this.user});

  factory SessionResponse.fromJson(Map<String, dynamic> json) =>
      _$SessionResponseFromJson(json);
}
