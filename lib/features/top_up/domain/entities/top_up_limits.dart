import 'package:equatable/equatable.dart';

import '../../../../core/entities/money.dart';

class TopUpLimits extends Equatable {
  final Money beneficiaryMonthlyLimit;
  final Money beneficiaryUsed;
  final Money monthlyLimit;
  final Money monthlyUsed;

  const TopUpLimits({
    required this.beneficiaryMonthlyLimit,
    required this.beneficiaryUsed,
    required this.monthlyLimit,
    required this.monthlyUsed,
  });

  Money get beneficiaryRemaining =>
      (beneficiaryMonthlyLimit - beneficiaryUsed).clampToZero();

  Money get monthlyRemaining => (monthlyLimit - monthlyUsed).clampToZero();

  Money get remaining => Aed.min(beneficiaryRemaining, monthlyRemaining);

  @override
  List<Object?> get props => [
    beneficiaryMonthlyLimit,
    beneficiaryUsed,
    monthlyLimit,
    monthlyUsed,
  ];
}
