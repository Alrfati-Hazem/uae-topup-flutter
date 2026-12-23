import '../../../../core/entities/money.dart';
import '../../../top_up/domain/policies/top_up_rules.dart';

class DemoAccount {
  final String name;
  final String phoneNumber;
  final bool isVerified;

  const DemoAccount({
    required this.name,
    required this.phoneNumber,
    required this.isVerified,
  });

  static const String password = 'demo1234';

  static const List<DemoAccount> all = [
    DemoAccount(
      name: 'Hazem Yousef',
      phoneNumber: '+971501112233',
      isVerified: false,
    ),
    DemoAccount(
      name: 'Yazan Khalid',
      phoneNumber: '+971504445566',
      isVerified: true,
    ),
  ];

  Money get beneficiaryMonthlyLimit => isVerified
      ? TopUpRules.verifiedBeneficiaryMonthlyLimit
      : TopUpRules.unverifiedBeneficiaryMonthlyLimit;
}
