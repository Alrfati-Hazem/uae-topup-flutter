import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:uae_topup/core/theme/app_screen_util.dart';
import 'package:uae_topup/core/theme/app_theme.dart';

void main() {
  group('AppScale.scaleFor', () {
    test('is 1 on the 390-wide design phone', () {
      expect(AppScale.scaleFor(const Size(390, 844)), 1);
    });

    test('follows the shortest side, so landscape keeps the phone scale', () {
      expect(AppScale.scaleFor(const Size(844, 390)), 1);
    });

    test('shrinks on narrower phones', () {
      expect(AppScale.scaleFor(const Size(360, 800)), closeTo(360 / 390, 1e-9));
    });

    test('grows on wider phones', () {
      expect(AppScale.scaleFor(const Size(430, 932)), closeTo(430 / 390, 1e-9));
    });

    test('never goes below the minimum on very small screens', () {
      expect(AppScale.scaleFor(const Size(320, 568)), AppScale.minScale);
    });

    test('stops at the maximum on tablets', () {
      expect(AppScale.scaleFor(const Size(820, 1180)), AppScale.maxScale);
    });
  });

  group('AppScreenUtilInit', () {
    Future<void> pumpAt(WidgetTester tester, Size size) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        AppScreenUtilInit(builder: (_) => const SizedBox.shrink()),
      );
    }

    testWidgets('gives .w .h .r .sp the same factor on a phone', (
      tester,
    ) async {
      await pumpAt(tester, const Size(360, 800));
      const s = 360 / 390;

      expect(16.w, closeTo(16 * s, 1e-9));
      expect(16.h, closeTo(16 * s, 1e-9));
      expect(16.r, closeTo(16 * s, 1e-9));
      expect(16.sp, closeTo(16 * s, 1e-9));
    });

    testWidgets('caps every factor on a tablet', (tester) async {
      await pumpAt(tester, const Size(1024, 1366));
      const s = AppScale.maxScale;

      expect(16.w, closeTo(16 * s, 1e-9));
      expect(16.h, closeTo(16 * s, 1e-9));
      expect(16.sp, closeTo(16 * s, 1e-9));
    });

    testWidgets('builds the app theme with scaled text sizes', (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      late TextTheme textTheme;

      await tester.pumpWidget(
        AppScreenUtilInit(
          builder: (_) => MaterialApp(
            theme: AppTheme.light,
            home: Builder(
              builder: (context) {
                textTheme = Theme.of(context).textTheme;
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      );

      const s = 360 / 390;
      expect(
        textTheme.bodyMedium!.fontSize,
        closeTo(Typography.englishLike2021.bodyMedium!.fontSize! * s, 1e-9),
      );
      expect(
        textTheme.headlineMedium!.fontSize,
        closeTo(Typography.englishLike2021.headlineMedium!.fontSize! * s, 1e-9),
      );
    });

    testWidgets('rescales when the window size changes', (tester) async {
      await pumpAt(tester, const Size(390, 844));
      expect(16.w, closeTo(16, 1e-9));

      tester.view.physicalSize = const Size(430, 932);
      await tester.pump();
      expect(16.w, closeTo(16 * 430 / 390, 1e-9));
    });
  });
}
