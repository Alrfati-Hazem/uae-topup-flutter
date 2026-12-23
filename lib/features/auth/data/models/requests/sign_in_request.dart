import 'package:json_annotation/json_annotation.dart';

part 'sign_in_request.g.dart';

@JsonSerializable(createFactory: false, fieldRename: FieldRename.snake)
class SignInRequest {
  final String phoneNumber;
  final String password;

  const SignInRequest({required this.phoneNumber, required this.password});

  Map<String, dynamic> toJson() => _$SignInRequestToJson(this);
}
