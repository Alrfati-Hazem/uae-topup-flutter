import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';
import 'app_colors.dart';

class AppTheme {
  const AppTheme._();

  static const String fontFamily = 'Raleway';

  static const Color brandNavy = Color(0xFF00426A);
  static const Color brandDeepBlue = Color(0xFF16547D);
  static const Color brandBlue = Color(0xFF1A93CC);
  static const Color brandCyan = Color(0xFF009BDA);
  static const Color brandRed = Color(0xFFC52D2F);
  static const Color ink = Color(0xFF1A191D);

  static ThemeData get light => _build(_lightScheme, AppColors.light);

  static ThemeData get dark => _build(_darkScheme, AppColors.dark);

  static final ColorScheme _lightScheme =
      ColorScheme.fromSeed(
        seedColor: brandNavy,
        brightness: Brightness.light,
      ).copyWith(
        primary: brandNavy,
        onPrimary: Colors.white,
        primaryContainer: const Color(0xFFDCEFFA),
        onPrimaryContainer: const Color(0xFF00304E),
        secondary: brandBlue,
        onSecondary: Colors.white,
        secondaryContainer: const Color(0xFFE3F2FA),
        onSecondaryContainer: brandNavy,
        tertiary: brandCyan,
        onTertiary: Colors.white,
        tertiaryContainer: const Color(0xFFD9F1FB),
        onTertiaryContainer: const Color(0xFF003E58),
        error: brandRed,
        onError: Colors.white,
        errorContainer: const Color(0xFFFBE6E6),
        onErrorContainer: const Color(0xFF6E1012),
        surface: const Color(0xFFF6F8FB),
        onSurface: ink,
        onSurfaceVariant: const Color(0xFF5E6672),
        surfaceContainerLowest: Colors.white,
        surfaceContainerLow: Colors.white,
        surfaceContainer: const Color(0xFFF0F3F7),
        surfaceContainerHigh: const Color(0xFFE9EEF3),
        surfaceContainerHighest: const Color(0xFFE2E8EF),
        outline: const Color(0xFFC3CBD5),
        outlineVariant: const Color(0xFFE3E8EF),
        inverseSurface: const Color(0xFF14202C),
        onInverseSurface: const Color(0xFFF2F5F8),
        inversePrimary: const Color(0xFF7CC6EC),
        shadow: const Color(0xFF0B2235),
        surfaceTint: Colors.transparent,
      );

  static final ColorScheme _darkScheme =
      ColorScheme.fromSeed(
        seedColor: brandNavy,
        brightness: Brightness.dark,
      ).copyWith(
        primary: const Color(0xFF7CC6EC),
        onPrimary: const Color(0xFF00283F),
        primaryContainer: const Color(0xFF0B3D5E),
        onPrimaryContainer: const Color(0xFFD6EEFA),
        secondary: const Color(0xFF4FB8E8),
        onSecondary: const Color(0xFF00263F),
        secondaryContainer: const Color(0xFF123A55),
        onSecondaryContainer: const Color(0xFFD6EEFA),
        tertiary: const Color(0xFF4DC3EF),
        onTertiary: const Color(0xFF00334A),
        error: const Color(0xFFFF8F8A),
        onError: const Color(0xFF5F1012),
        errorContainer: const Color(0xFF6E1F21),
        onErrorContainer: const Color(0xFFFFDAD7),
        surface: const Color(0xFF0B1520),
        onSurface: const Color(0xFFE6EDF3),
        onSurfaceVariant: const Color(0xFFA7B3C0),
        surfaceContainerLowest: const Color(0xFF08111A),
        surfaceContainerLow: const Color(0xFF111E2B),
        surfaceContainer: const Color(0xFF152536),
        surfaceContainerHigh: const Color(0xFF1B2D40),
        surfaceContainerHighest: const Color(0xFF22364B),
        outline: const Color(0xFF4A5A6B),
        outlineVariant: const Color(0xFF22344A),
        inverseSurface: const Color(0xFFE6EDF3),
        onInverseSurface: const Color(0xFF14202C),
        inversePrimary: brandNavy,
        shadow: Colors.black,
        surfaceTint: Colors.transparent,
      );

  static ThemeData _build(ColorScheme colorScheme, AppColors appColors) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: colorScheme.brightness,
      fontFamily: fontFamily,
      typography: _scaledTypography(colorScheme),
    );
    final t = base.textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );
    final textTheme = _withLiningFigures(
      t.copyWith(
        displaySmall: t.displaySmall?.copyWith(fontWeight: FontWeight.w700),
        headlineLarge: t.headlineLarge?.copyWith(fontWeight: FontWeight.w700),
        headlineMedium: t.headlineMedium?.copyWith(
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
        headlineSmall: t.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        titleLarge: t.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        titleMedium: t.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        titleSmall: t.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        bodyLarge: t.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
        bodyMedium: t.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
        bodySmall: t.bodySmall?.copyWith(
          fontWeight: FontWeight.w500,
          color: colorScheme.onSurfaceVariant,
        ),
        labelLarge: t.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        labelMedium: t.labelMedium?.copyWith(fontWeight: FontWeight.w600),
        labelSmall: t.labelSmall?.copyWith(fontWeight: FontWeight.w600),
      ),
    );

    final roundedMedium = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.medium),
    );
    final inputRadius = BorderRadius.circular(AppRadius.medium);
    OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: inputRadius,
          borderSide: BorderSide(color: color, width: width),
        );
    final buttonText = textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w700,
      letterSpacing: 0.2,
    );

    return base.copyWith(
      extensions: [appColors],
      scaffoldBackgroundColor: colorScheme.surface,
      canvasColor: colorScheme.surface,
      dividerColor: colorScheme.outlineVariant,
      iconTheme: base.iconTheme.copyWith(size: 24.r),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        foregroundColor: colorScheme.onSurface,
        actionsIconTheme: IconThemeData(color: colorScheme.primary, size: 24.r),
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: colorScheme.primary,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        margin: EdgeInsets.zero,
        color: colorScheme.surfaceContainerLow,
        shadowColor: appColors.cardShadow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
          side: BorderSide(color: colorScheme.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: Size.fromHeight(52.h),
          shape: roundedMedium,
          textStyle: buttonText,
          disabledBackgroundColor: colorScheme.surfaceContainerHigh,
          disabledForegroundColor: colorScheme.onSurfaceVariant,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: Size(0, 44.h),
          shape: roundedMedium,
          foregroundColor: colorScheme.primary,
          side: BorderSide(color: colorScheme.outline),
          textStyle: textTheme.labelLarge,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: roundedMedium,
          textStyle: textTheme.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerLowest,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        border: inputBorder(colorScheme.outline),
        enabledBorder: inputBorder(colorScheme.outline),
        focusedBorder: inputBorder(colorScheme.secondary, 1.6),
        errorBorder: inputBorder(colorScheme.error),
        focusedErrorBorder: inputBorder(colorScheme.error, 1.6),
        labelStyle: textTheme.bodyLarge?.copyWith(
          color: colorScheme.onSurfaceVariant,
        ),
        floatingLabelStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.primary,
          fontWeight: FontWeight.w700,
        ),
        hintStyle: textTheme.bodyLarge?.copyWith(
          color: colorScheme.onSurfaceVariant.withValues(alpha: 0.7),
        ),
        prefixIconColor: colorScheme.onSurfaceVariant,
        errorStyle: textTheme.bodySmall?.copyWith(color: colorScheme.error),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colorScheme.secondary,
        linearTrackColor: colorScheme.surfaceContainerHighest,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: roundedMedium,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        showDragHandle: true,
        backgroundColor: colorScheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        dragHandleColor: colorScheme.outline,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.large),
        ),
        titleTextStyle: textTheme.titleLarge,
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
      ),
      listTileTheme: ListTileThemeData(shape: roundedMedium),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surfaceContainerLowest,
        surfaceTintColor: Colors.transparent,
        shape: roundedMedium,
        textStyle: textTheme.bodyLarge,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(AppRadius.small),
        ),
        textStyle: textTheme.bodySmall?.copyWith(
          color: colorScheme.onInverseSurface,
        ),
      ),
    );
  }

  static TextTheme _withLiningFigures(TextTheme t) {
    const features = [
      FontFeature.liningFigures(),
      FontFeature.tabularFigures(),
    ];
    TextStyle? f(TextStyle? s) => s?.copyWith(fontFeatures: features);
    return TextTheme(
      displayLarge: f(t.displayLarge),
      displayMedium: f(t.displayMedium),
      displaySmall: f(t.displaySmall),
      headlineLarge: f(t.headlineLarge),
      headlineMedium: f(t.headlineMedium),
      headlineSmall: f(t.headlineSmall),
      titleLarge: f(t.titleLarge),
      titleMedium: f(t.titleMedium),
      titleSmall: f(t.titleSmall),
      bodyLarge: f(t.bodyLarge),
      bodyMedium: f(t.bodyMedium),
      bodySmall: f(t.bodySmall),
      labelLarge: f(t.labelLarge),
      labelMedium: f(t.labelMedium),
      labelSmall: f(t.labelSmall),
    );
  }

  static Typography _scaledTypography(ColorScheme colorScheme) {
    final factor = ScreenUtil().scaleText;
    return Typography.material2021(
      platform: defaultTargetPlatform,
      colorScheme: colorScheme,
      englishLike: Typography.englishLike2021.apply(fontSizeFactor: factor),
      dense: Typography.dense2021.apply(fontSizeFactor: factor),
      tall: Typography.tall2021.apply(fontSizeFactor: factor),
    );
  }
}
