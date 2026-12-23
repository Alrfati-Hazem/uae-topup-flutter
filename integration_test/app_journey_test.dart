import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uae_topup/features/beneficiaries/presentation/widgets/add_beneficiary_sheet.dart';
import 'package:uae_topup/features/beneficiaries/presentation/widgets/beneficiary_card.dart';
import 'package:uae_topup/features/top_up/presentation/pages/top_up_success_page.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/amount_option_tile.dart';
import 'package:uae_topup/features/top_up/presentation/widgets/transaction_tile.dart';
import 'package:uae_topup/main.dart' as app;

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpUntil(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    final end = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(end)) {
      await tester.pump(const Duration(milliseconds: 100));
      if (finder.evaluate().isNotEmpty) return;
    }
    throw TestFailure('Timed out waiting for $finder');
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 20; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> screenshot(WidgetTester tester, String name) async {
    await settle(tester);
    await binding.takeScreenshot(name);
  }

  Future<void> arriveAt(WidgetTester tester, Finder finder) async {
    await pumpUntil(tester, finder);
    await settle(tester);
  }

  Future<void> openHomeMenu(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await settle(tester);
  }

  Finder topUpButtonOf(String nickname) => find.descendant(
    of: find.ancestor(
      of: find.text(nickname),
      matching: find.byType(BeneficiaryCard),
    ),
    matching: find.widgetWithText(FilledButton, 'Top up'),
  );

  testWidgets('top-up journey', (tester) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    await const FlutterSecureStorage().deleteAll();

    app.main();
    await arriveAt(tester, find.text('Demo accounts'));
    await screenshot(tester, '00_login');

    await tester.tap(find.text('Hazem Yousef'));
    await pumpUntil(tester, find.text('Mom'));
    await screenshot(tester, '01_home');

    await tester.tap(topUpButtonOf('Sara'));
    await pumpUntil(tester, find.byType(AmountOptionTile));
    await screenshot(tester, '02_top_up');

    await tester.tap(find.text('AED 20'));
    await settle(tester);
    await screenshot(tester, '03_amount_selected');

    await tester.tap(find.widgetWithText(FilledButton, 'Top up AED 20'));
    await pumpUntil(tester, find.text('Confirm and pay'));
    await screenshot(tester, '04_confirm');

    await tester.tap(find.text('Confirm and pay'));
    await pumpUntil(tester, find.byType(TopUpSuccessPage));
    await screenshot(tester, '05_success');

    await tester.tap(find.widgetWithText(FilledButton, 'Done'));
    await arriveAt(tester, find.text('Mom'));

    await tester.tap(topUpButtonOf('Mom'));
    await pumpUntil(tester, find.text('Over limit'));
    await screenshot(tester, '06_limits');
    await tester.pageBack();
    await arriveAt(tester, find.text('Mom'));

    await tester.tap(find.text('Add'));
    await pumpUntil(tester, find.byType(AddBeneficiarySheet));
    await tester.tap(find.widgetWithText(FilledButton, 'Add beneficiary'));
    await settle(tester);
    await screenshot(tester, '07_add_validation');

    await tester.enterText(
      find.widgetWithText(TextField, 'Nickname'),
      'Brother',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'UAE mobile number'),
      '0567778899',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Add beneficiary'));
    await pumpUntil(tester, find.text('Brother was added.'));
    await screenshot(tester, '08_beneficiary_added');

    await tester.tap(find.byTooltip('History'));
    await pumpUntil(tester, find.text('Transaction history'));
    await pumpUntil(tester, find.textContaining('+ AED 3 fee'));
    await screenshot(tester, '09_history');

    await tester.tap(find.byType(TransactionTile).first);
    await pumpUntil(tester, find.text('Top-up details'));
    await screenshot(tester, '12_transaction_details');
    await tester.tapAt(const Offset(20, 80));
    await arriveAt(tester, find.text('Transaction history'));
    await tester.tap(find.byTooltip('Back'));
    await arriveAt(tester, find.text('Mom'));

    await tester.tap(find.byTooltip('Demo controls'));
    await pumpUntil(tester, find.text('Simulate offline'));
    await tester.tap(find.text('Simulate offline'));
    await settle(tester);
    await tester.tapAt(const Offset(20, 80));
    await pumpUntil(
      tester,
      find.text("You're offline. Showing your last saved data."),
    );
    await screenshot(tester, '10_offline');

    await tester.tap(find.byTooltip('Demo controls'));
    await pumpUntil(tester, find.text('Simulate offline'));
    await tester.tap(find.text('Simulate offline'));
    await settle(tester);
    await tester.tapAt(const Offset(20, 80));
    await settle(tester);

    await openHomeMenu(tester);
    await tester.tap(find.text('العربية'));
    await pumpUntil(tester, find.text('المستفيدون'));
    await screenshot(tester, '11_home_arabic');

    await openHomeMenu(tester);
    await tester.tap(find.text('English'));
    await settle(tester);

    await openHomeMenu(tester);
    await tester.tap(find.text('Sign out'));
    await pumpUntil(tester, find.text('Sign out?'));
    await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
    await arriveAt(tester, find.text('Demo accounts'));

    await tester.tap(find.text('Yazan Khalid'));
    await pumpUntil(tester, find.text('Dad'));
    await screenshot(tester, '13_home_verified');

    await openHomeMenu(tester);
    await tester.tap(find.text('Sign out'));
    await pumpUntil(tester, find.text('Sign out?'));
    await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
    await arriveAt(tester, find.text('Demo accounts'));
  });
}
