// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_up_receipt_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopUpReceiptResponse _$TopUpReceiptResponseFromJson(
  Map<String, dynamic> json,
) => TopUpReceiptResponse(
  transaction: json['transaction'] == null
      ? null
      : TransactionResponse.fromJson(
          json['transaction'] as Map<String, dynamic>,
        ),
  user: json['user'] == null
      ? null
      : UserResponse.fromJson(json['user'] as Map<String, dynamic>),
  beneficiary: json['beneficiary'] == null
      ? null
      : BeneficiaryResponse.fromJson(
          json['beneficiary'] as Map<String, dynamic>,
        ),
);
