import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uae_topup/core/bloc/theme/theme_cubit.dart';
import 'package:uae_topup/core/constants/app_constants.dart';

class _MockPreferences extends Mock implements SharedPreferencesWithCache {}

void main() {
  late _MockPreferences preferences;

  ThemeCubit buildCubit({String? saved}) {
    when(() => preferences.getString(SettingsKeys.themeMode)).thenReturn(saved);
    final cubit = ThemeCubit(preferences);
    addTearDown(cubit.close);
    return cubit;
  }

  setUp(() {
    preferences = _MockPreferences();
    when(() => preferences.setString(any(), any())).thenAnswer((_) async {});
  });

  test('follows the system theme when nothing was saved', () {
    expect(buildCubit().state, ThemeMode.system);
  });

  test('restores the saved theme', () {
    expect(buildCubit(saved: 'dark').state, ThemeMode.dark);
    expect(buildCubit(saved: 'light').state, ThemeMode.light);
  });

  test('ignores an unknown saved value', () {
    expect(buildCubit(saved: 'sepia').state, ThemeMode.system);
  });

  test(
    'toggle switches to the opposite of what is on screen and saves it',
    () async {
      final cubit = buildCubit();

      await cubit.toggle(Brightness.light);
      expect(cubit.state, ThemeMode.dark);
      verify(
        () => preferences.setString(SettingsKeys.themeMode, 'dark'),
      ).called(1);

      await cubit.toggle(Brightness.dark);
      expect(cubit.state, ThemeMode.light);
      verify(
        () => preferences.setString(SettingsKeys.themeMode, 'light'),
      ).called(1);
    },
  );

  test('does not save when the mode is unchanged', () async {
    final cubit = buildCubit(saved: 'dark');

    await cubit.setMode(ThemeMode.dark);

    verifyNever(() => preferences.setString(any(), any()));
  });
}
