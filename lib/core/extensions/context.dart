import 'package:easy_localization/easy_localization.dart' show EasyLocalization;
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

extension ContextThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  AppColors get appColors => theme.extension<AppColors>() ?? AppColors.light;
}

extension ContextLocalizationX on BuildContext {
  List<LocalizationsDelegate<dynamic>> get appLocalizationDelegates => [
    EasyLocalization.of(this)!.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];
}
