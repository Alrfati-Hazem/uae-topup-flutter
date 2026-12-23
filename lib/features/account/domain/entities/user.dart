import 'package:equatable/equatable.dart';

import '../../../../core/entities/money.dart';

class User extends Equatable {
  final String id;
  final String name;
  final Money balance;

  final bool isVerified;

  final Money monthlyTopUpTotal;

  const User({
    required this.id,
    required this.name,
    required this.balance,
    required this.isVerified,
    required this.monthlyTopUpTotal,
  });

  User copyWith({
    Money? balance,
    bool? isVerified,
    Money? monthlyTopUpTotal,
  }) => User(
    id: id,
    name: name,
    balance: balance ?? this.balance,
    isVerified: isVerified ?? this.isVerified,
    monthlyTopUpTotal: monthlyTopUpTotal ?? this.monthlyTopUpTotal,
  );

  @override
  List<Object?> get props => [
    id,
    name,
    balance,
    isVerified,
    monthlyTopUpTotal,
  ];
}
