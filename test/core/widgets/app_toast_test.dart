import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uae_topup/core/entities/app_base_error.dart';
import 'package:uae_topup/core/widgets/app_toast.dart';

import '../../helpers/pump_app.dart';

void main() {
  late BuildContext ctx;

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  Future<void> pump(WidgetTester tester) => pumpLocalizedApp(
    tester,
    Builder(
      builder: (context) {
        ctx = context;
        return const SizedBox.expand();
      },
    ),
  );

  testWidgets('shows a success toast and hides it after its duration', (
    tester,
  ) async {
    await pump(tester);

    AppToast.showSuccess(ctx, 'Brother was added.');
    await settle(tester);

    expect(find.text('Brother was added.'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_rounded), findsOneWidget);

    for (var i = 0; i < 90; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Brother was added.'), findsNothing);
    await flushToasts(tester);
  });

  testWidgets('a new toast replaces the current one', (tester) async {
    await pump(tester);

    AppToast.showInfo(ctx, 'First');
    await settle(tester);
    AppToast.showWarning(ctx, 'Second');
    await settle(tester);

    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
    await flushToasts(tester);
  });

  testWidgets('does not block taps on the toolbar above it', (tester) async {
    var tapped = false;
    await pumpLocalizedApp(
      tester,
      Builder(
        builder: (context) {
          ctx = context;
          return Align(
            alignment: Alignment.topCenter,
            child: TextButton(
              onPressed: () => tapped = true,
              child: const Text('Toolbar action'),
            ),
          );
        },
      ),
    );

    AppToast.showInfo(ctx, 'Saved');
    await settle(tester);
    await tester.tap(find.text('Toolbar action'));
    await tester.pump();

    expect(tapped, isTrue);
    expect(find.text('Saved'), findsOneWidget);
    await flushToasts(tester);
  });

  testWidgets('holding the toast pauses its countdown', (tester) async {
    await pump(tester);

    AppToast.showInfo(ctx, 'Hold me');
    await settle(tester);
    final gesture = await tester.startGesture(
      tester.getCenter(find.text('Hold me')),
    );
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Hold me'), findsOneWidget);

    await gesture.up();
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.text('Hold me'), findsNothing);
    await flushToasts(tester);
  });

  testWidgets('tapping the toast dismisses it', (tester) async {
    await pump(tester);

    AppToast.showInfo(ctx, 'Tap me');
    await settle(tester);
    await tester.tap(find.text('Tap me'));
    await settle(tester);

    expect(find.text('Tap me'), findsNothing);
    await flushToasts(tester);
  });

  testWidgets('swiping the toast up dismisses it', (tester) async {
    await pump(tester);

    AppToast.showInfo(ctx, 'Swipe me');
    await settle(tester);
    await tester.fling(find.text('Swipe me'), const Offset(0, -120), 800);
    await settle(tester);

    expect(find.text('Swipe me'), findsNothing);
    await flushToasts(tester);
  });

  testWidgets('error toast shows the error message with the error icon', (
    tester,
  ) async {
    await pump(tester);

    AppToast.showError(ctx, const AppBaseError.unknown());
    await settle(tester);

    expect(find.byIcon(Icons.error_rounded), findsOneWidget);
    await flushToasts(tester);
  });

  testWidgets('is announced to assistive technology as a live region', (
    tester,
  ) async {
    await pump(tester);
    final handle = tester.ensureSemantics();

    AppToast.showSuccess(ctx, 'Saved');
    await settle(tester);

    expect(
      tester.getSemantics(find.text('Saved')),
      isSemantics(isLiveRegion: true, label: 'Saved'),
    );
    handle.dispose();
    await flushToasts(tester);
  });
}
