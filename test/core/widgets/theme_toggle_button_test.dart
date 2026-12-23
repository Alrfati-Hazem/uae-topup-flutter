import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uae_topup/core/bloc/theme/theme_cubit.dart';
import 'package:uae_topup/core/widgets/theme_toggle_button.dart';

import '../../helpers/pump_app.dart';

class _MockPreferences extends Mock implements SharedPreferencesWithCache {}

void main() {
  testWidgets('switches a light screen to the dark theme', (tester) async {
    final preferences = _MockPreferences();
    when(() => preferences.getString(any())).thenReturn(null);
    when(() => preferences.setString(any(), any())).thenAnswer((_) async {});
    final cubit = ThemeCubit(preferences);
    addTearDown(cubit.close);

    await pumpLocalizedApp(
      tester,
      BlocProvider.value(value: cubit, child: const ThemeToggleButton()),
    );

    expect(find.byIcon(Icons.dark_mode_rounded), findsOneWidget);
    expect(find.byTooltip('Switch to dark theme'), findsOneWidget);

    await tester.tap(find.byType(ThemeToggleButton));
    await tester.pump();

    expect(cubit.state, ThemeMode.dark);
  });
}
