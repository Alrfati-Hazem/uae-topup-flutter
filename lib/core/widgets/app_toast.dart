import 'dart:math' as math;

import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

import '../entities/app_base_error.dart';
import '../extensions/app_error.dart';
import '../extensions/context.dart';

enum AppToastType { success, error, warning, info }

abstract final class AppToast {
  static const ToastificationConfig config = ToastificationConfig(
    alignment: Alignment.topCenter,
    itemWidth: 560,
    maxToastLimit: 1,
    marginBuilder: _belowToolbar,
  );

  static EdgeInsetsGeometry _belowToolbar(
    BuildContext context,
    AlignmentGeometry alignment,
  ) => EdgeInsets.fromLTRB(12.w, kToolbarHeight + 4.h, 12.w, 0);

  static void showSuccess(BuildContext context, String message) =>
      _show(context, AppToastType.success, message);

  static void showInfo(BuildContext context, String message) =>
      _show(context, AppToastType.info, message);

  static void showWarning(BuildContext context, String message) =>
      _show(context, AppToastType.warning, message);

  static void showError(BuildContext context, AppBaseError? error) {
    final resolved = error ?? const AppBaseError.unknown();
    if (resolved.isSilent) return;
    _show(
      context,
      AppToastType.error,
      resolved.localizedMessage,
      icon: resolved.isConnectivityIssue ? Icons.wifi_off_rounded : null,
    );
  }

  static void _show(
    BuildContext context,
    AppToastType type,
    String message, {
    IconData? icon,
  }) {
    _haptic(type);
    final scheme = context.colorScheme;
    final style = _style(context, type);
    final isDark = scheme.brightness == Brightness.dark;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    toastification.show(
      context: context,
      type: switch (type) {
        AppToastType.success => ToastificationType.success,
        AppToastType.error => ToastificationType.error,
        AppToastType.warning => ToastificationType.warning,
        AppToastType.info => ToastificationType.info,
      },
      style: ToastificationStyle.flat,
      alignment: Alignment.topCenter,
      autoCloseDuration: _duration(type, message),
      animationDuration: reduceMotion
          ? Duration.zero
          : const Duration(milliseconds: 300),
      title: Semantics(
        container: true,
        liveRegion: true,
        child: Text(
          message,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
          style: context.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: scheme.onSurface,
          ),
        ),
      ),
      icon: Icon(icon ?? style.icon),
      primaryColor: style.tone,
      backgroundColor: isDark
          ? scheme.surfaceContainerHigh
          : scheme.surfaceContainerLowest,
      foregroundColor: scheme.onSurface,
      borderSide: BorderSide(color: scheme.outlineVariant),
      borderRadius: BorderRadius.circular(16.r),
      margin: EdgeInsets.zero,
      showProgressBar: true,
      closeOnClick: true,
      dragToClose: true,
      dismissDirection: DismissDirection.up,
      pauseOnHover: true,
    );
  }

  static Duration _duration(AppToastType type, String message) {
    final base = switch (type) {
      AppToastType.error => 5000,
      AppToastType.warning => 4500,
      _ => 3500,
    };
    final reading = math.max(0, message.length - 60) * 40;
    return Duration(milliseconds: math.min(base + reading, 8000));
  }

  static void _haptic(AppToastType type) {
    switch (type) {
      case AppToastType.success:
        HapticFeedback.lightImpact();
      case AppToastType.error:
        HapticFeedback.heavyImpact();
      case AppToastType.warning:
        HapticFeedback.mediumImpact();
      case AppToastType.info:
        HapticFeedback.selectionClick();
    }
  }

  static ({Color tone, IconData icon}) _style(
    BuildContext context,
    AppToastType type,
  ) {
    final colors = context.appColors;
    return switch (type) {
      AppToastType.success => (
        tone: colors.success,
        icon: Icons.check_circle_rounded,
      ),
      AppToastType.error => (
        tone: context.colorScheme.error,
        icon: Icons.error_rounded,
      ),
      AppToastType.warning => (
        tone: colors.warning,
        icon: Icons.warning_amber_rounded,
      ),
      AppToastType.info => (tone: colors.info, icon: Icons.info_rounded),
    };
  }
}
