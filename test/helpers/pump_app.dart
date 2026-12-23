import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toastification/toastification.dart';
import 'package:uae_topup/core/extensions/context.dart';
import 'package:uae_topup/core/theme/app_screen_util.dart';
import 'package:uae_topup/core/theme/app_theme.dart';
import 'package:uae_topup/core/widgets/app_toast.dart';
import 'package:uae_topup/gen/translations/codegen_loader.g.dart';

Future<void> pumpLocalizedApp(
  WidgetTester tester,
  Widget child, {
  Locale locale = const Locale('en'),
}) async {
  SharedPreferences.setMockInitialValues({});
  EasyLocalization.logger.enableBuildModes = [];
  await EasyLocalization.ensureInitialized();

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      fallbackLocale: const Locale('en'),
      startLocale: locale,
      saveLocale: false,
      path: 'assets/translations',
      assetLoader: const CodegenLoader(),
      child: Builder(
        builder: (context) => AppScreenUtilInit(
          builder: (_) => ToastificationWrapper(
            config: AppToast.config,
            child: MaterialApp(
              theme: AppTheme.light,
              localizationsDelegates: context.appLocalizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: Scaffold(body: child),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> flushToasts(WidgetTester tester) async {
  toastification.dismissAll(delayForAnimation: false);
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
