// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TransactionResponse _$TransactionResponseFromJson(Map<String, dynamic> json) =>
    TransactionResponse(
      id: json['id'] as String?,
      beneficiaryId: json['beneficiary_id'] as String?,
      beneficiaryNickname: json['beneficiary_nickname'] as String?,
      phoneNumber: json['phone_number'] as String?,
      amount: json['amount'] as num?,
      fee: json['fee'] as num?,
      total: json['total'] as num?,
      status: json['status'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$TransactionResponseToJson(
  TransactionResponse instance,
) => <String, dynamic>{
  'id': instance.id,
  'beneficiary_id': instance.beneficiaryId,
  'beneficiary_nickname': instance.beneficiaryNickname,
  'phone_number': instance.phoneNumber,
  'amount': instance.amount,
  'fee': instance.fee,
  'total': instance.total,
  'status': instance.status,
  'created_at': instance.createdAt?.toIso8601String(),
};
