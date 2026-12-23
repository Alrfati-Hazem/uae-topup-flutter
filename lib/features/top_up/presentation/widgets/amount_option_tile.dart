import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/pressable_scale.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/top_up_quote.dart';
import '../../domain/enums/top_up_violation.dart';

class AmountOptionTile extends StatelessWidget {
  final TopUpQuote quote;
  final bool isSelected;
  final VoidCallback? onTap;

  const AmountOptionTile({
    super.key,
    required this.quote,
    required this.isSelected,
    this.onTap,
  });

  static String? reasonFor(TopUpViolation? violation) => switch (violation) {
    null => null,
    TopUpViolation.insufficientBalance =>
      LocaleKeys.topUp_reasonLowBalance.tr(),
    TopUpViolation.beneficiaryMonthlyLimitExceeded ||
    TopUpViolation.monthlyLimitExceeded =>
      LocaleKeys.topUp_reasonOverLimit.tr(),
    TopUpViolation.invalidAmount || TopUpViolation.inactiveBeneficiary =>
      LocaleKeys.topUp_reasonUnavailable.tr(),
  };

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final appColors = context.appColors;
    final isEnabled = quote.isAllowed && onTap != null;
    final reason = reasonFor(quote.primaryViolation);
    final amountLabel = quote.amount.formatCompact();
    final split = amountLabel.indexOf(' ');
    final currency = amountLabel.substring(0, split + 1);
    final value = amountLabel.substring(split + 1);
    final radius = BorderRadius.circular(AppRadius.medium);

    final Color background;
    final Color foreground;
    final Color border;
    if (isSelected) {
      background = colorScheme.primary;
      foreground = colorScheme.onPrimary;
      border = colorScheme.primary;
    } else if (isEnabled) {
      background = colorScheme.surfaceContainerLowest;
      foreground = colorScheme.onSurface;
      border = colorScheme.outlineVariant;
    } else {
      background = colorScheme.surfaceContainer;
      foreground = colorScheme.onSurface.withValues(alpha: 0.38);
      border = Colors.transparent;
    }

    return Semantics(
      button: true,
      selected: isSelected,
      enabled: isEnabled,
      label: reason == null ? amountLabel : '$amountLabel, $reason',
      excludeSemantics: true,
      child: PressableScale(
        enabled: isEnabled,
        child: AnimatedContainer(
          duration: AppDurations.short,
          curve: Curves.easeOutCubic,
          decoration: BoxDecoration(
            color: background,
            borderRadius: radius,
            border: Border.all(color: border, width: 1.5),
            boxShadow: [
              if (isSelected)
                BoxShadow(
                  color: colorScheme.primary.withValues(alpha: 0.3),
                  blurRadius: 16.r,
                  offset: Offset(0, 6.h),
                )
              else if (isEnabled)
                BoxShadow(
                  color: appColors.cardShadow,
                  blurRadius: 10.r,
                  offset: Offset(0, 3.h),
                ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: radius,
              onTap: isEnabled
                  ? () {
                      HapticFeedback.selectionClick();
                      onTap!();
                    }
                  : null,
              child: Stack(
                children: [
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 8.h,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                    text: currency,
                                    style: context.textTheme.labelMedium
                                        ?.copyWith(
                                          color: foreground.withValues(
                                            alpha: isSelected ? 0.8 : 0.6,
                                          ),
                                        ),
                                  ),
                                  TextSpan(
                                    text: value,
                                    style: context.textTheme.titleLarge
                                        ?.copyWith(color: foreground),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          if (reason != null) ...[
                            SizedBox(height: 2.h),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.lock_outline_rounded,
                                  size: 11.r,
                                  color: colorScheme.error,
                                ),
                                SizedBox(width: 3.w),
                                Flexible(
                                  child: Text(
                                    reason,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: context.textTheme.labelSmall
                                        ?.copyWith(color: colorScheme.error),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  PositionedDirectional(
                    top: 6.r,
                    end: 6.r,
                    child: AnimatedScale(
                      scale: isSelected ? 1 : 0,
                      duration: AppDurations.short,
                      curve: Curves.easeOutBack,
                      child: Container(
                        width: 18.r,
                        height: 18.r,
                        decoration: BoxDecoration(
                          color: appColors.brandAccent,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.check_rounded,
                          size: 12.r,
                          color: context.colorScheme.onSecondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
