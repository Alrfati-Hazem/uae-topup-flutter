import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../gen/translations/locale_keys.g.dart';
import '../entities/app_base_error.dart';
import '../extensions/app_error.dart';
import '../extensions/context.dart';
import 'halo_icon.dart';

class AppErrorView extends StatelessWidget {
  final AppBaseError? error;
  final VoidCallback onRetry;

  const AppErrorView({super.key, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final error = this.error ?? const AppBaseError.unknown();
    final icon = error.isConnectivityIssue
        ? Icons.wifi_off_rounded
        : Icons.error_outline_rounded;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(32.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            HaloIcon(
              icon: icon,
              color: context.colorScheme.error,
              background: context.colorScheme.errorContainer,
            ),
            SizedBox(height: 16.h),
            Text(
              error.localizedTitle,
              style: context.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8.h),
            Text(
              error.localizedMessage,
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24.h),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(LocaleKeys.common_retry.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
