import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/entities/money.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/usage_progress_bar.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_avatar.dart';
import '../../domain/entities/top_up_limits.dart';

class TopUpLimitsCard extends StatelessWidget {
  final Beneficiary beneficiary;
  final TopUpLimits limits;
  final Money balance;

  const TopUpLimitsCard({
    super.key,
    required this.beneficiary,
    required this.limits,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BeneficiaryAvatar(nickname: beneficiary.nickname, radius: 26),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        beneficiary.nickname,
                        style: context.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text(
                          UaePhoneNumber.format(beneficiary.phoneNumber),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 18.h),
            _LimitRow(
              label: LocaleKeys.topUp_remainingForBeneficiary.tr(
                args: [beneficiary.nickname],
              ),
              remaining: limits.beneficiaryRemaining,
              used: limits.beneficiaryUsed,
              limit: limits.beneficiaryMonthlyLimit,
            ),
            SizedBox(height: 14.h),
            _LimitRow(
              label: LocaleKeys.topUp_remainingOverall.tr(),
              remaining: limits.monthlyRemaining,
              used: limits.monthlyUsed,
              limit: limits.monthlyLimit,
            ),
            SizedBox(height: 14.h),
            Row(
              children: [
                Expanded(
                  child: Text(
                    LocaleKeys.home_balanceLabel.tr(),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Text(
                  balance.format(),
                  style: context.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LimitRow extends StatelessWidget {
  final String label;
  final Money remaining;
  final Money used;
  final Money limit;

  const _LimitRow({
    required this.label,
    required this.remaining,
    required this.used,
    required this.limit,
  });

  @override
  Widget build(BuildContext context) {
    final subtle = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: subtle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: remaining.formatCompact(),
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: remaining.isZero
                          ? context.colorScheme.error
                          : null,
                    ),
                  ),
                  TextSpan(text: ' / ${limit.formatCompact()}', style: subtle),
                ],
              ),
              semanticsLabel: LocaleKeys.topUp_remainingOfLimit.tr(
                namedArgs: {
                  'remaining': remaining.formatCompact(),
                  'limit': limit.formatCompact(),
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 6.h),
        UsageProgressBar(used: used, limit: limit),
      ],
    );
  }
}
