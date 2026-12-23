import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_limits.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/top_up_limits_card.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

void main() {
  final limits = TopUpLimits(
    beneficiaryMonthlyLimit: Aed.of(500),
    beneficiaryUsed: Aed.of(450),
    monthlyLimit: Aed.of(3000),
    monthlyUsed: Aed.of(550),
  );

  Future<void> pump(WidgetTester tester) => pumpLocalizedApp(
    tester,
    TopUpLimitsCard(
      beneficiary: buildBeneficiary(nickname: 'Mom'),
      limits: limits,
      balance: Aed.of(1250),
    ),
  );

  testWidgets('shows what is left out of each limit', (tester) async {
    await pump(tester);

    expect(find.text('AED 50 / AED 500'), findsOneWidget);
    expect(find.text('AED 2,450 / AED 3,000'), findsOneWidget);
  });

  testWidgets('reads the remaining amount out of the limit in words', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await pump(tester);

    expect(find.bySemanticsLabel(RegExp('AED 50 left of AED 500')), findsOne);
    expect(
      find.bySemanticsLabel(RegExp('AED 2,450 left of AED 3,000')),
      findsOne,
    );
    expect(find.bySemanticsLabel(RegExp(' / ')), findsNothing);
    handle.dispose();
  });
}
