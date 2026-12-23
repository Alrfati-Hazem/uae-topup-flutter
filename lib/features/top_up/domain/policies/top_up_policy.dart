import 'package:injectable/injectable.dart';

import '../../../../core/entities/money.dart';
import '../../../account/domain/entities/user.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../entities/top_up_limits.dart';
import '../entities/top_up_quote.dart';
import '../enums/top_up_violation.dart';
import 'top_up_rules.dart';

@lazySingleton
class TopUpPolicy {
  const TopUpPolicy();

  Money beneficiaryMonthlyLimit({required bool isVerified}) => isVerified
      ? TopUpRules.verifiedBeneficiaryMonthlyLimit
      : TopUpRules.unverifiedBeneficiaryMonthlyLimit;

  Money beneficiaryMonthlyLimitFor(User user) =>
      beneficiaryMonthlyLimit(isVerified: user.isVerified);

  TopUpLimits limitsFor({
    required User user,
    required Beneficiary beneficiary,
  }) => TopUpLimits(
    beneficiaryMonthlyLimit: beneficiaryMonthlyLimitFor(user),
    beneficiaryUsed: beneficiary.monthlyTopUpAmount,
    monthlyLimit: TopUpRules.monthlyLimit,
    monthlyUsed: user.monthlyTopUpTotal,
  );

  TopUpQuote quote({
    required User user,
    required Beneficiary beneficiary,
    required Money amount,
  }) {
    final fee = TopUpRules.serviceFee;
    final total = amount + fee;
    final limits = limitsFor(user: user, beneficiary: beneficiary);

    final violations = <TopUpViolation>[
      if (!amount.isPositive) TopUpViolation.invalidAmount,
      if (!beneficiary.isActive) TopUpViolation.inactiveBeneficiary,
      if (total > user.balance) TopUpViolation.insufficientBalance,
      if (amount > limits.beneficiaryRemaining)
        TopUpViolation.beneficiaryMonthlyLimitExceeded,
      if (amount > limits.monthlyRemaining) TopUpViolation.monthlyLimitExceeded,
    ];

    return TopUpQuote(
      amount: amount,
      fee: fee,
      total: total,
      balanceAfter: user.balance - total,
      violations: List.unmodifiable(violations),
    );
  }

  bool canAddBeneficiary(int activeBeneficiariesCount) =>
      activeBeneficiariesCount < TopUpRules.maxActiveBeneficiaries;
}
