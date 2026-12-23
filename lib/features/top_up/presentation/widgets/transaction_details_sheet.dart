import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/date_time.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/receipt_row.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_avatar.dart';
import '../../domain/entities/top_up_transaction.dart';
import 'transaction_status_chip.dart';

Future<void> showTransactionDetailsSheet(
  BuildContext context, {
  required TopUpTransaction transaction,
}) {
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    builder: (_) => SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 20.h),
      child: TransactionDetails(transaction: transaction),
    ),
  );
}

class TransactionDetails extends StatelessWidget {
  final TopUpTransaction transaction;

  const TransactionDetails({super.key, required this.transaction});

  Future<void> _copyReference(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: transaction.id));
    if (!context.mounted) return;
    AppToast.showSuccess(context, LocaleKeys.topUpSuccess_referenceCopied.tr());
  }

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.toLanguageTag();
    final textTheme = context.textTheme;
    final scheme = context.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          LocaleKeys.transactions_detailsTitle.tr(),
          textAlign: TextAlign.center,
          style: textTheme.titleLarge,
        ),
        SizedBox(height: 20.h),
        Center(
          child: BeneficiaryAvatar(
            nickname: transaction.beneficiaryNickname,
            radius: 28,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          transaction.beneficiaryNickname,
          textAlign: TextAlign.center,
          style: textTheme.titleMedium,
        ),
        SizedBox(height: 2.h),
        Text(
          UaePhoneNumber.format(transaction.phoneNumber),
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        SizedBox(height: 16.h),
        Text(
          transaction.amount.format(),
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(color: scheme.primary),
        ),
        SizedBox(height: 8.h),
        Center(child: TransactionStatusChip(status: transaction.status)),
        SizedBox(height: 20.h),
        Card(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 6.h),
            child: Column(
              children: [
                ReceiptRow(
                  label: LocaleKeys.topUp_summaryAmount.tr(),
                  value: transaction.amount.format(),
                ),
                ReceiptRow(
                  label: LocaleKeys.topUp_summaryFee.tr(),
                  value: transaction.fee.format(),
                ),
                Divider(height: 12.h, indent: 16.w, endIndent: 16.w),
                ReceiptRow(
                  label: LocaleKeys.topUpSuccess_amountPaid.tr(),
                  value: transaction.total.format(),
                  emphasize: true,
                ),
                ReceiptRow(
                  label: LocaleKeys.topUpSuccess_date.tr(),
                  value: transaction.createdAt.formatDateTime(locale),
                ),
                ReceiptRow(
                  label: LocaleKeys.topUpSuccess_reference.tr(),
                  value: transaction.id,
                  onCopy: () => _copyReference(context),
                  copyTooltip: LocaleKeys.topUpSuccess_copyReference.tr(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
