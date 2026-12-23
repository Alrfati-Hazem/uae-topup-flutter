import 'package:equatable/equatable.dart';

import '../../../../core/entities/money.dart';
import '../enums/top_up_violation.dart';

class TopUpQuote extends Equatable {
  final Money amount;
  final Money fee;

  final Money total;
  final Money balanceAfter;

  final List<TopUpViolation> violations;

  const TopUpQuote({
    required this.amount,
    required this.fee,
    required this.total,
    required this.balanceAfter,
    required this.violations,
  });

  bool get isAllowed => violations.isEmpty;

  TopUpViolation? get primaryViolation =>
      violations.isEmpty ? null : violations.first;

  @override
  List<Object?> get props => [amount, fee, total, balanceAfter, violations];
}
