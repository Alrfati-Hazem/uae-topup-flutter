import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/entities/money.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../core/widgets/usage_progress_bar.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/beneficiary.dart';
import '../../domain/validators/uae_phone_number.dart';
import 'beneficiary_avatar.dart';

class BeneficiaryCard extends StatelessWidget {
  final Beneficiary beneficiary;

  final Money monthlyLimit;
  final bool isRemoving;
  final VoidCallback? onTopUp;
  final VoidCallback? onRemove;

  const BeneficiaryCard({
    super.key,
    required this.beneficiary,
    required this.monthlyLimit,
    this.isRemoving = false,
    this.onTopUp,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final used = beneficiary.monthlyTopUpAmount;
    final isLimitReached = used >= monthlyLimit;
    final subtleStyle = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return AnimatedOpacity(
      duration: AppDurations.short,
      opacity: isRemoving ? 0.5 : 1,
      child: PressableScale(
        enabled: !isRemoving,
        child: Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: isRemoving ? null : onTopUp,
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 14.h, 4.w, 14.h),
              child: Row(
                children: [
                  BeneficiaryAvatar(nickname: beneficiary.nickname),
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
                        SizedBox(height: 2.h),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            UaePhoneNumber.format(beneficiary.phoneNumber),
                            style: subtleStyle,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        UsageProgressBar(used: used, limit: monthlyLimit),
                        SizedBox(height: 6.h),
                        Text(
                          isLimitReached
                              ? LocaleKeys.beneficiaries_limitReached.tr()
                              : LocaleKeys.beneficiaries_usedThisMonth.tr(
                                  namedArgs: {
                                    'used': used.formatCompact(),
                                    'limit': monthlyLimit.formatCompact(),
                                  },
                                ),
                          style: subtleStyle?.copyWith(
                            color: isLimitReached
                                ? context.colorScheme.error
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: 8.w),
                  if (isRemoving)
                    Padding(
                      padding: EdgeInsets.all(12.r),
                      child: SizedBox.square(
                        dimension: 20.r,
                        child: const CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  else ...[
                    FilledButton.tonal(
                      onPressed: isLimitReached ? null : onTopUp,
                      style: FilledButton.styleFrom(
                        minimumSize: Size(0, 40.h),
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                      ),
                      child: Text(LocaleKeys.beneficiaries_topUp.tr()),
                    ),
                    PopupMenuButton<_BeneficiaryAction>(
                      tooltip: LocaleKeys.beneficiaries_moreOptions.tr(
                        args: [beneficiary.nickname],
                      ),
                      onSelected: (action) => switch (action) {
                        _BeneficiaryAction.remove => onRemove?.call(),
                      },
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: _BeneficiaryAction.remove,
                          child: ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: Icon(
                              Icons.delete_outline_rounded,
                              color: context.colorScheme.error,
                            ),
                            title: Text(LocaleKeys.common_remove.tr()),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _BeneficiaryAction { remove }
