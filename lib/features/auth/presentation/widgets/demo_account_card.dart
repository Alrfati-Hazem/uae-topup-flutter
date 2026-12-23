import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../beneficiaries/domain/validators/uae_phone_number.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_avatar.dart';
import '../utils/demo_account.dart';

class DemoAccountCard extends StatelessWidget {
  final DemoAccount account;
  final bool isLoading;
  final VoidCallback? onTap;

  const DemoAccountCard({
    super.key,
    required this.account,
    this.isLoading = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final subtleStyle = textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return PressableScale(
      enabled: onTap != null,
      haptic: true,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
            child: Row(
              children: [
                BeneficiaryAvatar(nickname: account.name, radius: 22),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8.w,
                        runSpacing: 4.h,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Text(account.name, style: textTheme.titleSmall),
                          _VerificationBadge(isVerified: account.isVerified),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        UaePhoneNumber.format(account.phoneNumber),
                        textDirection: TextDirection.ltr,
                        style: subtleStyle,
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        LocaleKeys.auth_demoLimit.tr(
                          namedArgs: {
                            'limit': account.beneficiaryMonthlyLimit
                                .formatCompact(),
                          },
                        ),
                        style: subtleStyle,
                      ),
                    ],
                  ),
                ),
                if (isLoading) ...[
                  SizedBox(width: 12.w),
                  SizedBox.square(
                    dimension: 20.r,
                    child: const CircularProgressIndicator(strokeWidth: 2.4),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _VerificationBadge extends StatelessWidget {
  final bool isVerified;

  const _VerificationBadge({required this.isVerified});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final scheme = context.colorScheme;
    final tone = isVerified ? colors.success : scheme.onSurfaceVariant;
    final background = isVerified
        ? colors.successContainer
        : scheme.surfaceContainerHighest;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isVerified ? Icons.verified_rounded : Icons.shield_outlined,
              size: 13.r,
              color: tone,
            ),
            SizedBox(width: 4.w),
            Text(
              isVerified
                  ? LocaleKeys.home_verified.tr()
                  : LocaleKeys.home_unverified.tr(),
              style: context.textTheme.labelSmall?.copyWith(color: tone),
            ),
          ],
        ),
      ),
    );
  }
}
