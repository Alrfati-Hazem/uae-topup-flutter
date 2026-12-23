import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/entities/money.dart';
import '../../../../core/extensions/context.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/top_up_quote.dart';

class TopUpSummaryCard extends StatelessWidget {
  final TopUpQuote quote;

  const TopUpSummaryCard({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            _SummaryRow(
              label: LocaleKeys.topUp_summaryAmount.tr(),
              value: quote.amount,
            ),
            _SummaryRow(
              label: LocaleKeys.topUp_summaryFee.tr(),
              value: quote.fee,
            ),
            Divider(height: 24.h),
            _SummaryRow(
              label: LocaleKeys.topUp_summaryTotal.tr(),
              value: quote.total,
              isEmphasized: true,
            ),
            _SummaryRow(
              label: LocaleKeys.topUp_summaryBalanceAfter.tr(),
              value: quote.balanceAfter,
              isMuted: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final Money value;
  final bool isEmphasized;
  final bool isMuted;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.isEmphasized = false,
    this.isMuted = false,
  });

  @override
  Widget build(BuildContext context) {
    final base = isEmphasized
        ? context.textTheme.titleMedium
        : context.textTheme.bodyMedium;
    final style = base?.copyWith(
      color: isMuted ? context.colorScheme.onSurfaceVariant : null,
    );
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(
            value.format(),
            style: style?.copyWith(
              fontWeight: isEmphasized ? FontWeight.w700 : FontWeight.w500,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
