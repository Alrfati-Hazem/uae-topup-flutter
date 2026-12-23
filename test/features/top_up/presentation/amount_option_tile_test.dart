import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/features/top_up/domain/policies/top_up_policy.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/amount_option_tile.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

void main() {
  const policy = TopUpPolicy();

  testWidgets('allowed option is tappable and shows no reason', (
    tester,
  ) async {
    var taps = 0;
    final quote = policy.quote(
      user: buildUser(),
      beneficiary: buildBeneficiary(),
      amount: Aed.of(50),
    );
    await pumpLocalizedApp(
      tester,
      AmountOptionTile(quote: quote, isSelected: false, onTap: () => taps++),
    );

    expect(find.text('AED 50'), findsOneWidget);
    await tester.tap(find.byType(AmountOptionTile));
    expect(taps, 1);
  });

  testWidgets('option over the limit is disabled and says why', (
    tester,
  ) async {
    var taps = 0;
    final quote = policy.quote(
      user: buildUser(),
      beneficiary: buildBeneficiary(monthlyAed: 450),
      amount: Aed.of(75),
    );
    await pumpLocalizedApp(
      tester,
      AmountOptionTile(quote: quote, isSelected: false, onTap: () => taps++),
    );

    expect(find.text('Over limit'), findsOneWidget);
    await tester.tap(find.byType(AmountOptionTile));
    expect(taps, 0);
    expect(
      tester.getSemantics(find.byType(AmountOptionTile)),
      matchesSemantics(
        label: 'AED 75, Over limit',
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        hasSelectedState: true,
      ),
    );
  });

  testWidgets('option above the balance says "Low balance"', (tester) async {
    final quote = policy.quote(
      user: buildUser(balanceAed: 20),
      beneficiary: buildBeneficiary(),
      amount: Aed.of(20),
    );
    await pumpLocalizedApp(
      tester,
      AmountOptionTile(quote: quote, isSelected: false, onTap: () {}),
    );
    expect(find.text('Low balance'), findsOneWidget);
  });
}
