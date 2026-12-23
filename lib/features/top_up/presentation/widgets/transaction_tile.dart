import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/date_time.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_avatar.dart';
import '../../domain/entities/top_up_transaction.dart';
import 'transaction_status_chip.dart';

class TransactionTile extends StatelessWidget {
  final TopUpTransaction transaction;
  final VoidCallback? onTap;
  final bool isFirstInGroup;
  final bool isLastInGroup;

  const TransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
    this.isFirstInGroup = true,
    this.isLastInGroup = true,
  });

  @override
  Widget build(BuildContext context) {
    final locale = context.locale.toLanguageTag();
    final scheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isFailed = transaction.status == TopUpTransactionStatus.failed;
    final corner = Radius.circular(16.r);
    final radius = BorderRadius.vertical(
      top: isFirstInGroup ? corner : Radius.zero,
      bottom: isLastInGroup ? corner : Radius.zero,
    );

    return Material(
      color: scheme.surfaceContainerLowest,
      borderRadius: radius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
              child: Row(
                children: [
                  BeneficiaryAvatar(
                    nickname: transaction.beneficiaryNickname,
                    radius: 20,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transaction.beneficiaryNickname,
                          style: textTheme.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: 4.h),
                        Wrap(
                          spacing: 6.w,
                          runSpacing: 4.h,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              transaction.createdAt.formatTime(locale),
                              style: textTheme.bodySmall,
                            ),
                            if (transaction.status !=
                                TopUpTransactionStatus.success)
                              TransactionStatusChip(
                                status: transaction.status,
                                compact: true,
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        isFailed
                            ? transaction.total.formatCompact()
                            : '−${transaction.total.formatCompact()}',
                        textDirection: TextDirection.ltr,
                        style: textTheme.titleSmall?.copyWith(
                          color: isFailed ? scheme.onSurfaceVariant : null,
                          decoration: isFailed
                              ? TextDecoration.lineThrough
                              : null,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        LocaleKeys.transactions_breakdown.tr(
                          namedArgs: {
                            'amount': transaction.amount.formatCompact(),
                            'fee': transaction.fee.formatCompact(),
                          },
                        ),
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (!isLastInGroup)
              Divider(height: 1, indent: 66.w, endIndent: 14.w),
          ],
        ),
      ),
    );
  }
}
