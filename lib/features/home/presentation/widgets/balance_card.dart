import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/usage_progress_bar.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../account/domain/entities/user.dart';
import '../../../top_up/domain/policies/top_up_rules.dart';

class BalanceCard extends StatelessWidget {
  final User user;

  const BalanceCard({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final onCard = colors.onBalanceCard;
    final muted = onCard.withValues(alpha: 0.8);
    final textTheme = context.textTheme;

    final radius = BorderRadius.circular(AppRadius.large);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          colors: colors.balanceCardGradient,
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        boxShadow: [
          BoxShadow(
            color: colors.balanceCardGradient.first.withValues(alpha: 0.35),
            blurRadius: 24.r,
            offset: Offset(0, 12.h),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: CustomPaint(
          painter: _BrandArcsPainter(
            color: onCard,
            textDirection: Directionality.of(context),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        LocaleKeys.home_balanceLabel.tr(),
                        style: textTheme.bodyMedium?.copyWith(color: muted),
                      ),
                    ),
                    _VerificationChip(isVerified: user.isVerified),
                  ],
                ),
                SizedBox(height: 6.h),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: AlignmentDirectional.centerStart,
                  child: Text(
                    user.balance.format(),
                    style: textTheme.headlineMedium?.copyWith(color: onCard),
                  ),
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        LocaleKeys.home_monthlyUsage.tr(),
                        style: textTheme.bodySmall?.copyWith(color: muted),
                      ),
                    ),
                    Text(
                      LocaleKeys.home_usageOf.tr(
                        namedArgs: {
                          'used': user.monthlyTopUpTotal.formatCompact(),
                          'limit': TopUpRules.monthlyLimit.formatCompact(),
                        },
                      ),
                      style: textTheme.bodySmall?.copyWith(
                        color: onCard,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                UsageProgressBar(
                  used: user.monthlyTopUpTotal,
                  limit: TopUpRules.monthlyLimit,
                  color: onCard,
                  trackColor: onCard.withValues(alpha: 0.25),
                ),
                if (!user.isVerified) ...[
                  SizedBox(height: 12.h),
                  Text(
                    LocaleKeys.home_unverifiedHint.tr(
                      args: [
                        TopUpRules.unverifiedBeneficiaryMonthlyLimit
                            .formatCompact(),
                      ],
                    ),
                    style: textTheme.bodySmall?.copyWith(color: muted),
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

class _BrandArcsPainter extends CustomPainter {
  final Color color;
  final TextDirection textDirection;

  const _BrandArcsPainter({required this.color, required this.textDirection});

  @override
  void paint(Canvas canvas, Size size) {
    final isRtl = textDirection == TextDirection.rtl;
    final center = Offset(
      isRtl ? size.width * 0.06 : size.width * 0.94,
      size.height * 0.02,
    );
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..color = color.withValues(alpha: 0.09);
    for (final r in const [0.3, 0.48, 0.66, 0.84]) {
      canvas.drawCircle(center, size.width * r, stroke);
    }
    canvas.drawCircle(
      center,
      size.width * 0.18,
      Paint()..color = color.withValues(alpha: 0.06),
    );
  }

  @override
  bool shouldRepaint(_BrandArcsPainter old) =>
      old.color != color || old.textDirection != textDirection;
}

class _VerificationChip extends StatelessWidget {
  final bool isVerified;

  const _VerificationChip({required this.isVerified});

  @override
  Widget build(BuildContext context) {
    final onCard = context.appColors.onBalanceCard;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: onCard.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(100.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isVerified ? Icons.verified_rounded : Icons.shield_outlined,
              size: 16.r,
              color: onCard,
            ),
            SizedBox(width: 4.w),
            Text(
              isVerified
                  ? LocaleKeys.home_verified.tr()
                  : LocaleKeys.home_unverified.tr(),
              style: context.textTheme.labelMedium?.copyWith(color: onCard),
            ),
          ],
        ),
      ),
    );
  }
}
