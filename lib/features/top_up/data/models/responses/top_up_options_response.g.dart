// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_up_options_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TopUpOptionsResponse _$TopUpOptionsResponseFromJson(
  Map<String, dynamic> json,
) => TopUpOptionsResponse(
  amounts: (json['amounts'] as List<dynamic>?)?.map((e) => e as num).toList(),
  currency: json['currency'] as String?,
);

Map<String, dynamic> _$TopUpOptionsResponseToJson(
  TopUpOptionsResponse instance,
) => <String, dynamic>{
  'amounts': instance.amounts,
  'currency': instance.currency,
};
