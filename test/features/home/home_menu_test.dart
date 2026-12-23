import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uae_topup/core/bloc/theme/theme_cubit.dart';
import 'package:uae_topup/features/home/presentation/widgets/home_menu.dart';

import '../../helpers/pump_app.dart';

class _MockPreferences extends Mock implements SharedPreferencesWithCache {}

void main() {
  late ThemeCubit themeCubit;
  late int languageToggles;
  late int signOuts;

  Future<void> openMenu(WidgetTester tester) async {
    final preferences = _MockPreferences();
    when(() => preferences.getString(any())).thenReturn(null);
    when(() => preferences.setString(any(), any())).thenAnswer((_) async {});
    themeCubit = ThemeCubit(preferences);
    addTearDown(themeCubit.close);
    languageToggles = 0;
    signOuts = 0;

    await pumpLocalizedApp(
      tester,
      BlocProvider.value(
        value: themeCubit,
        child: HomeMenu(
          onToggleLanguage: () => languageToggles++,
          onSignOut: () => signOuts++,
        ),
      ),
    );
    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await tester.pumpAndSettle();
  }

  testWidgets('groups language, theme and sign out with labels', (
    tester,
  ) async {
    await openMenu(tester);

    expect(find.text('العربية'), findsOneWidget);
    expect(find.text('Switch to dark theme'), findsOneWidget);
    expect(find.text('Sign out'), findsOneWidget);
  });

  testWidgets('the theme item switches to the dark theme', (tester) async {
    await openMenu(tester);

    await tester.tap(find.text('Switch to dark theme'));
    await tester.pumpAndSettle();

    expect(themeCubit.state, ThemeMode.dark);
  });

  testWidgets('the language and sign out items call back', (tester) async {
    await openMenu(tester);
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_vert_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    expect(languageToggles, 1);
    expect(signOuts, 1);
  });
}
