import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart'
    show Clipboard, ClipboardData, HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/date_time.dart';
import '../../../../core/widgets/app_base_screen.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/receipt_row.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/top_up_receipt.dart';

@RoutePage()
class TopUpSuccessPage extends StatelessWidget {
  final TopUpReceipt receipt;

  const TopUpSuccessPage({super.key, required this.receipt});

  void _done(BuildContext context) => context.router.popUntilRoot();

  Future<void> _copyReference(BuildContext context, String reference) async {
    await Clipboard.setData(ClipboardData(text: reference));
    if (!context.mounted) return;
    AppToast.showSuccess(context, LocaleKeys.topUpSuccess_referenceCopied.tr());
  }

  @override
  Widget build(BuildContext context) {
    final transaction = receipt.transaction;
    final locale = context.locale.toLanguageTag();

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _done(context);
      },
      child: AppBaseScreen(
        showOfflineBanner: false,
        bottomAction: FilledButton(
          onPressed: () => _done(context),
          child: Text(LocaleKeys.topUpSuccess_done.tr()),
        ),
        body: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(24.r),
            children: [
              SizedBox(height: 32.h),
              const _SuccessIcon(),
              SizedBox(height: 24.h),
              Semantics(
                liveRegion: true,
                child: Text(
                  LocaleKeys.topUpSuccess_title.tr(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineMedium,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                LocaleKeys.topUpSuccess_message.tr(
                  namedArgs: {
                    'amount': transaction.amount.format(),
                    'name': transaction.beneficiaryNickname,
                  },
                ),
                textAlign: TextAlign.center,
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 32.h),
              Card(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: Column(
                    children: [
                      ReceiptRow(
                        label: LocaleKeys.topUpSuccess_reference.tr(),
                        value: transaction.id,
                        onCopy: () => _copyReference(context, transaction.id),
                        copyTooltip: LocaleKeys.topUpSuccess_copyReference.tr(),
                      ),
                      ReceiptRow(
                        label: LocaleKeys.topUpSuccess_date.tr(),
                        value: transaction.createdAt.formatDateTime(locale),
                      ),
                      ReceiptRow(
                        label: LocaleKeys.topUpSuccess_amountPaid.tr(),
                        value: transaction.total.format(),
                        emphasize: true,
                      ),
                      ReceiptRow(
                        label: LocaleKeys.topUpSuccess_newBalance.tr(),
                        value: receipt.user.balance.format(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SuccessIcon extends StatefulWidget {
  const _SuccessIcon();

  @override
  State<_SuccessIcon> createState() => _SuccessIconState();
}

class _SuccessIconState extends State<_SuccessIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      HapticFeedback.mediumImpact();
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1;
      } else {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final size = 104.r;
    final scale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.45, curve: Curves.easeOutBack),
    );
    final check = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 0.8, curve: Curves.easeOutCubic),
    );
    final halo = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.3, 1, curve: Curves.easeOut),
    );

    return ExcludeSemantics(
      child: Center(
        child: SizedBox.square(
          dimension: size * 1.6,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: (1 - halo.value) * 0.5,
                  child: Container(
                    width: size * (1 + 0.6 * halo.value),
                    height: size * (1 + 0.6 * halo.value),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: colors.success, width: 2),
                    ),
                  ),
                ),
                Transform.scale(
                  scale: scale.value,
                  child: Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colors.successContainer,
                      boxShadow: [
                        BoxShadow(
                          color: colors.success.withValues(alpha: 0.25),
                          blurRadius: 24.r,
                          offset: Offset(0, 8.h),
                        ),
                      ],
                    ),
                    child: CustomPaint(
                      painter: _CheckPainter(
                        progress: check.value,
                        color: colors.success,
                        strokeWidth: 7.r,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckPainter extends CustomPainter {
  final double progress;
  final Color color;
  final double strokeWidth;

  const _CheckPainter({
    required this.progress,
    required this.color,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final path = Path()
      ..moveTo(size.width * 0.29, size.height * 0.52)
      ..lineTo(size.width * 0.44, size.height * 0.66)
      ..lineTo(size.width * 0.72, size.height * 0.37);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * progress), paint);
    }
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      old.progress != progress || old.color != color;
}
