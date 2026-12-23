import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_transaction.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/transaction_tile.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

void main() {
  TopUpTransaction transaction({
    TopUpTransactionStatus status = TopUpTransactionStatus.success,
  }) {
    final t = buildReceipt(
      user: buildUser(),
      beneficiary: buildBeneficiary(),
      amountAed: 20,
    ).transaction;
    return TopUpTransaction(
      id: t.id,
      beneficiaryId: t.beneficiaryId,
      beneficiaryNickname: t.beneficiaryNickname,
      phoneNumber: t.phoneNumber,
      amount: t.amount,
      fee: t.fee,
      total: t.total,
      status: status,
      createdAt: DateTime(2026, 12, 21, 14, 5),
    );
  }

  testWidgets('shows what left the balance and how it splits', (tester) async {
    await pumpLocalizedApp(tester, TransactionTile(transaction: transaction()));

    expect(find.text('−AED 23'), findsOneWidget);
    expect(find.text('AED 20 + AED 3 fee'), findsOneWidget);
    expect(find.textContaining('2:05'), findsOneWidget);
    expect(find.textContaining('+971 50 123 4567'), findsNothing);
    expect(find.text('Successful'), findsNothing);
  });

  testWidgets('calls out a failed top-up and does not show it as spent', (
    tester,
  ) async {
    await pumpLocalizedApp(
      tester,
      TransactionTile(
        transaction: transaction(status: TopUpTransactionStatus.failed),
      ),
    );

    expect(find.text('Failed'), findsOneWidget);
    expect(find.text('−AED 23'), findsNothing);
    expect(find.text('AED 23'), findsOneWidget);
  });

  testWidgets('calls out a pending top-up', (tester) async {
    await pumpLocalizedApp(
      tester,
      TransactionTile(
        transaction: transaction(status: TopUpTransactionStatus.pending),
      ),
    );

    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('opens details when tapped', (tester) async {
    var taps = 0;
    await pumpLocalizedApp(
      tester,
      TransactionTile(transaction: transaction(), onTap: () => taps++),
    );

    await tester.tap(find.byType(TransactionTile));
    expect(taps, 1);
  });
}
