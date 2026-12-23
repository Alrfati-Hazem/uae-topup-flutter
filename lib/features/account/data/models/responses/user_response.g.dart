// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserResponse _$UserResponseFromJson(Map<String, dynamic> json) => UserResponse(
  id: json['id'] as String?,
  name: json['name'] as String?,
  balance: json['balance'] as num?,
  currency: json['currency'] as String?,
  isVerified: json['is_verified'] as bool?,
  monthlyTopUpTotal: json['monthly_top_up_total'] as num?,
);

Map<String, dynamic> _$UserResponseToJson(UserResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'balance': instance.balance,
      'currency': instance.currency,
      'is_verified': instance.isVerified,
      'monthly_top_up_total': instance.monthlyTopUpTotal,
    };
