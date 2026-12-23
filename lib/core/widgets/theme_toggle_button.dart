import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../gen/translations/locale_keys.g.dart';
import '../bloc/theme/theme_cubit.dart';
import '../extensions/context.dart';

class ThemeToggleButton extends StatelessWidget {
  final Color? color;

  const ThemeToggleButton({super.key, this.color});

  @override
  Widget build(BuildContext context) {
    final brightness = context.theme.brightness;
    final isDark = brightness == Brightness.dark;
    return IconButton(
      tooltip: isDark
          ? LocaleKeys.common_useLightTheme.tr()
          : LocaleKeys.common_useDarkTheme.tr(),
      icon: Icon(isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
      color: color,
      onPressed: () => context.read<ThemeCubit>().toggle(brightness),
    );
  }
}
