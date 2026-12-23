import 'package:json_annotation/json_annotation.dart';

part 'add_beneficiary_request.g.dart';

@JsonSerializable(createFactory: false, fieldRename: FieldRename.snake)
class AddBeneficiaryRequest {
  final String nickname;

  final String phoneNumber;

  const AddBeneficiaryRequest({
    required this.nickname,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() => _$AddBeneficiaryRequestToJson(this);
}
