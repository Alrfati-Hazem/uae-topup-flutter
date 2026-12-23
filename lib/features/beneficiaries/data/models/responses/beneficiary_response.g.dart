// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'beneficiary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BeneficiaryResponse _$BeneficiaryResponseFromJson(Map<String, dynamic> json) =>
    BeneficiaryResponse(
      id: json['id'] as String?,
      nickname: json['nickname'] as String?,
      phoneNumber: json['phone_number'] as String?,
      isActive: json['is_active'] as bool?,
      monthlyTopUpAmount: json['monthly_top_up_amount'] as num?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$BeneficiaryResponseToJson(
  BeneficiaryResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'nickname': instance.nickname,
  'phone_number': instance.phoneNumber,
  'is_active': instance.isActive,
  'monthly_top_up_amount': instance.monthlyTopUpAmount,
  'created_at': instance.createdAt?.toIso8601String(),
};
