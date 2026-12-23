import '../../../../core/entities/money.dart';

class TopUpRules {
  const TopUpRules._();

  static final Money serviceFee = Aed.of(3);

  static final Money unverifiedBeneficiaryMonthlyLimit = Aed.of(500);

  static final Money verifiedBeneficiaryMonthlyLimit = Aed.of(1000);

  static final Money monthlyLimit = Aed.of(3000);

  static const int maxActiveBeneficiaries = 5;

  static const int nicknameMaxLength = 20;

  static final List<Money> defaultOptions = List.unmodifiable([
    Aed.of(5),
    Aed.of(10),
    Aed.of(20),
    Aed.of(30),
    Aed.of(50),
    Aed.of(75),
    Aed.of(100),
  ]);
}
