import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/bloc/theme/theme_cubit.dart';
import '../../../../core/extensions/context.dart';
import '../../../../gen/translations/locale_keys.g.dart';

enum _HomeMenuAction { language, theme, signOut }

class HomeMenu extends StatelessWidget {
  final VoidCallback onToggleLanguage;
  final VoidCallback onSignOut;

  const HomeMenu({
    super.key,
    required this.onToggleLanguage,
    required this.onSignOut,
  });

  void _onSelected(BuildContext context, _HomeMenuAction action) {
    switch (action) {
      case _HomeMenuAction.language:
        onToggleLanguage();
      case _HomeMenuAction.theme:
        context.read<ThemeCubit>().toggle(context.theme.brightness);
      case _HomeMenuAction.signOut:
        onSignOut();
    }
  }

  PopupMenuItem<_HomeMenuAction> _item(
    _HomeMenuAction action,
    IconData icon,
    String label,
  ) => PopupMenuItem(
    value: action,
    child: Row(
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        Flexible(child: Text(label)),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final isDark = context.theme.brightness == Brightness.dark;
    return PopupMenuButton<_HomeMenuAction>(
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (action) => _onSelected(context, action),
      itemBuilder: (_) => [
        _item(
          _HomeMenuAction.language,
          Icons.translate_rounded,
          LocaleKeys.common_switchLanguage.tr(),
        ),
        _item(
          _HomeMenuAction.theme,
          isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
          isDark
              ? LocaleKeys.common_useLightTheme.tr()
              : LocaleKeys.common_useDarkTheme.tr(),
        ),
        const PopupMenuDivider(),
        _item(
          _HomeMenuAction.signOut,
          Icons.logout_rounded,
          LocaleKeys.auth_signOut.tr(),
        ),
      ],
    );
  }
}
