import 'package:json_annotation/json_annotation.dart';

part 'top_up_request.g.dart';

@JsonSerializable(createFactory: false, fieldRename: FieldRename.snake)
class TopUpRequest {
  final String beneficiaryId;

  final num amount;

  const TopUpRequest({required this.beneficiaryId, required this.amount});

  Map<String, dynamic> toJson() => _$TopUpRequestToJson(this);
}
