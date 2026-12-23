import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/features/top_up/domain/enums/top_up_violation.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_rules.dart';

import '../../../helpers/fixtures.dart';

void main() {
  const policy = TopUpPolicy();

  group('TopUpPolicy — acceptance criteria', () {
    test('AC: options are AED 5, 10, 20, 30, 50, 75, 100', () {
      expect(TopUpRules.defaultOptions.map((m) => m.aed), [
        5,
        10,
        20,
        30,
        50,
        75,
        100,
      ]);
    });

    test('AC: an AED 3 fee is charged on every top-up', () {
      final quote = policy.quote(
        user: buildUser(balanceAed: 100),
        beneficiary: buildBeneficiary(),
        amount: Aed.of(20),
      );
      expect(quote.fee, Aed.of(3));
      expect(quote.total, Aed.of(23));
      expect(quote.balanceAfter, Aed.of(77));
      expect(quote.isAllowed, isTrue);
    });

    group('AC: amount must be covered by the balance', () {
      test('allowed when balance equals amount + fee exactly', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 53),
          beneficiary: buildBeneficiary(),
          amount: Aed.of(50),
        );
        expect(quote.isAllowed, isTrue);
        expect(quote.balanceAfter, Aed.zero);
      });

      test('rejected when the fee is not covered', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 50),
          beneficiary: buildBeneficiary(),
          amount: Aed.of(50),
        );
        expect(quote.violations, [TopUpViolation.insufficientBalance]);
      });

      test('works with balances that have fils', () {
        final user = buildUser().copyWith(balance: Aed.fromNum(52.99));
        final quote = policy.quote(
          user: user,
          beneficiary: buildBeneficiary(),
          amount: Aed.of(50),
        );
        expect(quote.violations, [TopUpViolation.insufficientBalance]);
      });
    });

    group('AC: unverified user — AED 500 per beneficiary per month', () {
      test('allowed up to exactly the limit', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 2000),
          beneficiary: buildBeneficiary(monthlyAed: 400),
          amount: Aed.of(100),
        );
        expect(quote.isAllowed, isTrue);
      });

      test('rejected one step over the limit', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 2000),
          beneficiary: buildBeneficiary(monthlyAed: 450),
          amount: Aed.of(75),
        );
        expect(quote.violations, [
          TopUpViolation.beneficiaryMonthlyLimitExceeded,
        ]);
      });
    });

    group('AC: verified user — AED 1,000 per beneficiary per month', () {
      test('can go past AED 500', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 2000, isVerified: true),
          beneficiary: buildBeneficiary(monthlyAed: 900),
          amount: Aed.of(100),
        );
        expect(quote.isAllowed, isTrue);
      });

      test('rejected over AED 1,000', () {
        final quote = policy.quote(
          user: buildUser(balanceAed: 2000, isVerified: true),
          beneficiary: buildBeneficiary(monthlyAed: 950),
          amount: Aed.of(75),
        );
        expect(quote.violations, [
          TopUpViolation.beneficiaryMonthlyLimitExceeded,
        ]);
      });

      test('limit depends on verification', () {
        expect(
          policy.beneficiaryMonthlyLimitFor(buildUser(isVerified: true)),
          Aed.of(1000),
        );
        expect(
          policy.beneficiaryMonthlyLimitFor(buildUser()),
          Aed.of(500),
        );
      });
    });

    group('AC: AED 3,000 per month across all beneficiaries', () {
      test('allowed up to exactly AED 3,000', () {
        final quote = policy.quote(
          user: buildUser(
            balanceAed: 5000,
            isVerified: true,
            monthlyTotalAed: 2900,
          ),
          beneficiary: buildBeneficiary(monthlyAed: 0),
          amount: Aed.of(100),
        );
        expect(quote.isAllowed, isTrue);
      });

      test('rejected over AED 3,000 even if the beneficiary has room', () {
        final quote = policy.quote(
          user: buildUser(
            balanceAed: 5000,
            isVerified: true,
            monthlyTotalAed: 2950,
          ),
          beneficiary: buildBeneficiary(monthlyAed: 0),
          amount: Aed.of(75),
        );
        expect(quote.violations, [TopUpViolation.monthlyLimitExceeded]);
      });
    });

    test('reports every broken rule, most actionable first', () {
      final quote = policy.quote(
        user: buildUser(balanceAed: 10, monthlyTotalAed: 2990),
        beneficiary: buildBeneficiary(monthlyAed: 500, isActive: false),
        amount: Aed.of(20),
      );
      expect(quote.violations, [
        TopUpViolation.inactiveBeneficiary,
        TopUpViolation.insufficientBalance,
        TopUpViolation.beneficiaryMonthlyLimitExceeded,
        TopUpViolation.monthlyLimitExceeded,
      ]);
      expect(quote.primaryViolation, TopUpViolation.inactiveBeneficiary);
    });

    test('rejects zero or negative amounts', () {
      final quote = policy.quote(
        user: buildUser(),
        beneficiary: buildBeneficiary(),
        amount: Aed.zero,
      );
      expect(quote.violations, contains(TopUpViolation.invalidAmount));
    });

    test('limitsFor reports remaining room against both limits', () {
      final limits = policy.limitsFor(
        user: buildUser(monthlyTotalAed: 2800),
        beneficiary: buildBeneficiary(monthlyAed: 100),
      );
      expect(limits.beneficiaryRemaining, Aed.of(400));
      expect(limits.monthlyRemaining, Aed.of(200));
      expect(limits.remaining, Aed.of(200));
    });

    test('AC: max 5 active beneficiaries', () {
      expect(policy.canAddBeneficiary(4), isTrue);
      expect(policy.canAddBeneficiary(5), isFalse);
    });
  });
}
