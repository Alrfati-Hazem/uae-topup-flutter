import 'package:equatable/equatable.dart';

import '../../../../core/entities/money.dart';

class Beneficiary extends Equatable {
  final String id;

  final String nickname;

  final String phoneNumber;
  final bool isActive;

  final Money monthlyTopUpAmount;
  final DateTime? createdAt;

  const Beneficiary({
    required this.id,
    required this.nickname,
    required this.phoneNumber,
    required this.isActive,
    required this.monthlyTopUpAmount,
    this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    nickname,
    phoneNumber,
    isActive,
    monthlyTopUpAmount,
    createdAt,
  ];
}
