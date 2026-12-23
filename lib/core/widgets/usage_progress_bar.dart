import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../entities/money.dart';
import '../extensions/context.dart';

class UsageProgressBar extends StatelessWidget {
  final Money used;
  final Money limit;
  final Color? trackColor;
  final Color? color;
  final double height;

  const UsageProgressBar({
    super.key,
    required this.used,
    required this.limit,
    this.trackColor,
    this.color,
    this.height = 6,
  });

  double get _progress =>
      limit.isPositive ? (used.fils / limit.fils).clamp(0.0, 1.0) : 1;

  @override
  Widget build(BuildContext context) {
    final progress = _progress;
    final barColor =
        color ??
        (progress >= 1
            ? context.colorScheme.error
            : progress >= 0.8
            ? context.appColors.warning
            : context.colorScheme.primary);

    return ClipRRect(
      borderRadius: BorderRadius.circular(height.r),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: progress),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
        builder: (context, value, _) => LinearProgressIndicator(
          value: value,
          minHeight: height.h,
          color: barColor,
          backgroundColor:
              trackColor ?? context.colorScheme.surfaceContainerHighest,
        ),
      ),
    );
  }
}
