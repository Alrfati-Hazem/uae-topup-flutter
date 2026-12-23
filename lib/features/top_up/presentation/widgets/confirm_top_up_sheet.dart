import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_avatar.dart';
import '../../domain/entities/top_up_quote.dart';
import 'top_up_summary_card.dart';

Future<bool> showConfirmTopUpSheet(
  BuildContext context, {
  required Beneficiary beneficiary,
  required TopUpQuote quote,
}) async {
  final confirmed = await showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (context) => SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            LocaleKeys.topUp_confirmTitle.tr(),
            textAlign: TextAlign.center,
            style: context.textTheme.titleLarge,
          ),
          SizedBox(height: 20.h),
          Center(
            child: BeneficiaryAvatar(
              nickname: beneficiary.nickname,
              radius: 28,
            ),
          ),
          SizedBox(height: 10.h),
          Text(
            beneficiary.nickname,
            textAlign: TextAlign.center,
            style: context.textTheme.titleMedium,
          ),
          SizedBox(height: 2.h),
          Text(
            UaePhoneNumber.format(beneficiary.phoneNumber),
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 16.h),
          Text(
            quote.amount.format(),
            textAlign: TextAlign.center,
            style: context.textTheme.headlineMedium?.copyWith(
              color: context.colorScheme.primary,
            ),
          ),
          SizedBox(height: 20.h),
          TopUpSummaryCard(quote: quote),
          SizedBox(height: 12.h),
          Text(
            LocaleKeys.topUp_confirmMessage.tr(
              namedArgs: {
                'amount': quote.amount.format(),
                'name': beneficiary.nickname,
                'phone': '‎${UaePhoneNumber.format(beneficiary.phoneNumber)}',
                'total': quote.total.format(),
                'fee': quote.fee.format(),
              },
            ),
            textAlign: TextAlign.center,
            style: context.textTheme.bodySmall,
          ),
          SizedBox(height: 20.h),
          FilledButton.icon(
            onPressed: () {
              HapticFeedback.mediumImpact();
              Navigator.of(context).pop(true);
            },
            icon: Icon(Icons.lock_rounded, size: 18.r),
            label: Text(LocaleKeys.topUp_confirmAction.tr()),
          ),
          SizedBox(height: 8.h),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(LocaleKeys.common_cancel.tr()),
          ),
        ],
      ),
    ),
  );
  return confirmed ?? false;
}
