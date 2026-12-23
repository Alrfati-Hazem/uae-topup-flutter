import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/entities/money.dart';
import '../../../domain/entities/beneficiary.dart';

part 'beneficiary_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class BeneficiaryResponse {
  final String? id;
  final String? nickname;
  final String? phoneNumber;
  final bool? isActive;

  final num? monthlyTopUpAmount;
  final DateTime? createdAt;

  BeneficiaryResponse({
    this.id,
    this.nickname,
    this.phoneNumber,
    this.isActive,
    this.monthlyTopUpAmount,
    this.createdAt,
  });

  factory BeneficiaryResponse.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryResponseFromJson(json);

  Map<String, dynamic> toJson() => _$BeneficiaryResponseToJson(this);
}

extension BeneficiaryResponseMapper on BeneficiaryResponse {
  Beneficiary toEntity() => Beneficiary(
    id: id ?? '',
    nickname: nickname ?? '',
    phoneNumber: phoneNumber ?? '',
    isActive: isActive ?? true,
    monthlyTopUpAmount: Aed.fromNum(monthlyTopUpAmount ?? 0),
    createdAt: createdAt?.toLocal(),
  );
}
