import 'package:json_annotation/json_annotation.dart';

import '../../../../../core/entities/money.dart';
import '../../../domain/entities/user.dart';

part 'user_response.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class UserResponse {
  final String? id;
  final String? name;
  final num? balance;
  final String? currency;
  final bool? isVerified;

  final num? monthlyTopUpTotal;

  UserResponse({
    this.id,
    this.name,
    this.balance,
    this.currency,
    this.isVerified,
    this.monthlyTopUpTotal,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) =>
      _$UserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$UserResponseToJson(this);
}

extension UserResponseMapper on UserResponse {
  User toEntity() => User(
    id: id ?? '',
    name: name ?? '',
    balance: Aed.fromNum(balance ?? 0),
    isVerified: isVerified ?? false,
    monthlyTopUpTotal: Aed.fromNum(monthlyTopUpTotal ?? 0),
  );
}
