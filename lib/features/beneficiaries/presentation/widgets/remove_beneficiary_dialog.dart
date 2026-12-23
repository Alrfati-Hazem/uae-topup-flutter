import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/beneficiary.dart';

Future<bool> showRemoveBeneficiaryDialog(
  BuildContext context,
  Beneficiary beneficiary,
) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        LocaleKeys.beneficiaries_removeTitle.tr(args: [beneficiary.nickname]),
      ),
      content: Text(LocaleKeys.beneficiaries_removeMessage.tr()),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(LocaleKeys.common_cancel.tr()),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: context.colorScheme.error,
            foregroundColor: context.colorScheme.onError,
            minimumSize: Size(0, 40.h),
          ),
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(LocaleKeys.common_remove.tr()),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
