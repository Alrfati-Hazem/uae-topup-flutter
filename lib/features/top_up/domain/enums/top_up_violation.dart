import '../../../../core/errors/top_up_errors.dart';

enum TopUpViolation {
  invalidAmount(TopUpErrorCodes.invalidAmount),
  inactiveBeneficiary(TopUpErrorCodes.beneficiaryInactive),
  insufficientBalance(TopUpErrorCodes.insufficientBalance),
  beneficiaryMonthlyLimitExceeded(
    TopUpErrorCodes.beneficiaryMonthlyLimitExceeded,
  ),
  monthlyLimitExceeded(TopUpErrorCodes.monthlyLimitExceeded);

  final String errorCode;

  const TopUpViolation(this.errorCode);
}
