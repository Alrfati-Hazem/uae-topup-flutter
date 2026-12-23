import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../constants/app_constants.dart';

@injectable
class ThemeCubit extends Cubit<ThemeMode> {
  final SharedPreferencesWithCache _preferences;

  ThemeCubit(this._preferences) : super(_restore(_preferences));

  static ThemeMode _restore(SharedPreferencesWithCache preferences) {
    final saved = preferences.getString(SettingsKeys.themeMode);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == saved,
      orElse: () => ThemeMode.system,
    );
  }

  Future<void> toggle(Brightness current) => setMode(
    current == Brightness.dark ? ThemeMode.light : ThemeMode.dark,
  );

  Future<void> setMode(ThemeMode mode) async {
    if (mode == state) return;
    emit(mode);
    await _preferences.setString(SettingsKeys.themeMode, mode.name);
  }
}
