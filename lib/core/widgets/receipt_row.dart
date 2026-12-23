import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../extensions/context.dart';

class ReceiptRow extends StatelessWidget {
  final String label;
  final String value;
  final bool emphasize;
  final VoidCallback? onCopy;
  final String? copyTooltip;

  const ReceiptRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasize = false,
    this.onCopy,
    this.copyTooltip,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            value,
            style: (emphasize ? textTheme.titleMedium : textTheme.bodyMedium)
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (onCopy != null) ...[
            SizedBox(width: 4.w),
            IconButton(
              tooltip: copyTooltip,
              visualDensity: VisualDensity.compact,
              iconSize: 18.r,
              color: context.colorScheme.primary,
              icon: const Icon(Icons.copy_rounded),
              onPressed: onCopy,
            ),
          ],
        ],
      ),
    );
  }
}
