import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/top_up_transaction.dart';

class TransactionStatusChip extends StatelessWidget {
  final TopUpTransactionStatus status;
  final bool compact;

  const TransactionStatusChip({
    super.key,
    required this.status,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final (label, icon, tone, background) = switch (status) {
      TopUpTransactionStatus.success => (
        LocaleKeys.transactions_statusSuccess.tr(),
        Icons.check_circle_rounded,
        colors.success,
        colors.successContainer,
      ),
      TopUpTransactionStatus.pending => (
        LocaleKeys.transactions_statusPending.tr(),
        Icons.schedule_rounded,
        colors.warning,
        colors.warningContainer,
      ),
      TopUpTransactionStatus.failed => (
        LocaleKeys.transactions_statusFailed.tr(),
        Icons.error_rounded,
        scheme.error,
        scheme.errorContainer,
      ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 6.w : 10.w,
          vertical: compact ? 2.h : 4.h,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: compact ? 12.r : 14.r, color: tone),
            SizedBox(width: 4.w),
            Text(
              label,
              style:
                  (compact
                          ? context.textTheme.labelSmall
                          : context.textTheme.labelMedium)
                      ?.copyWith(color: tone),
            ),
          ],
        ),
      ),
    );
  }
}
