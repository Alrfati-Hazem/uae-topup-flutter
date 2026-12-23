import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_transaction.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/transaction_details_sheet.dart';

import '../../../helpers/fixtures.dart';
import '../../../helpers/pump_app.dart';

void main() {
  final transaction = buildReceipt(
    user: buildUser(),
    beneficiary: buildBeneficiary(),
    amountAed: 20,
  ).transaction;

  Future<void> pumpDetails(WidgetTester tester, {TopUpTransaction? of}) =>
      pumpLocalizedApp(
        tester,
        SingleChildScrollView(
          child: TransactionDetails(transaction: of ?? transaction),
        ),
      );

  testWidgets('shows the full breakdown of the top-up', (tester) async {
    await pumpDetails(tester);

    expect(find.text('Top-up details'), findsOneWidget);
    expect(find.text('Mom'), findsOneWidget);
    expect(find.text('+971 50 123 4567'), findsOneWidget);
    expect(find.text('AED 20.00'), findsNWidgets(2));
    expect(find.text('AED 3.00'), findsOneWidget);
    expect(find.text('AED 23.00'), findsOneWidget);
    expect(find.text('txn_1'), findsOneWidget);
    expect(find.text('Successful'), findsOneWidget);
  });

  testWidgets('copies the reference', (tester) async {
    String? copied;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      },
    );
    await pumpDetails(tester);

    await tester.ensureVisible(find.byTooltip('Copy reference'));
    await tester.tap(find.byTooltip('Copy reference'));
    await tester.pump();

    expect(copied, 'txn_1');
    await flushToasts(tester);
  });

  testWidgets('marks a failed top-up', (tester) async {
    final failed = TopUpTransaction(
      id: transaction.id,
      beneficiaryId: transaction.beneficiaryId,
      beneficiaryNickname: transaction.beneficiaryNickname,
      phoneNumber: transaction.phoneNumber,
      amount: transaction.amount,
      fee: transaction.fee,
      total: transaction.total,
      status: TopUpTransactionStatus.failed,
      createdAt: transaction.createdAt,
    );
    await pumpDetails(tester, of: failed);

    expect(find.text('Failed'), findsOneWidget);
  });
}
