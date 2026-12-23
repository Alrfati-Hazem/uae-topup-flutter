import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../gen/translations/locale_keys.g.dart';

Future<bool> showSignOutDialog(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(LocaleKeys.auth_signOutTitle.tr()),
      content: Text(LocaleKeys.auth_signOutMessage.tr()),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(LocaleKeys.common_cancel.tr()),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: Size(0, 40.h)),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(LocaleKeys.auth_signOut.tr()),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
