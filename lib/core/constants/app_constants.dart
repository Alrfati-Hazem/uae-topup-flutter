import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppPadding {
  const AppPadding._();

  static double get page => 16.r;
  static double get card => 16.r;
  static double get section => 24.h;

  static EdgeInsets get pageInsets => EdgeInsets.all(page);
  static EdgeInsets get pageHorizontalInsets =>
      EdgeInsets.symmetric(horizontal: page);
}

class AppRadius {
  const AppRadius._();

  static double get small => 6.r;
  static double get medium => 10.r;
  static double get large => 16.r;
}

class AppLayout {
  const AppLayout._();

  static const double maxContentWidth = 640;
}

class AppDurations {
  const AppDurations._();

  static const Duration short = Duration(milliseconds: 200);
  static const Duration medium = Duration(milliseconds: 350);
}

class SettingsKeys {
  const SettingsKeys._();

  static const String themeMode = 'settings.theme_mode';
}

class CacheKeys {
  const CacheKeys._();

  static const String prefix = 'cache.';
  static const String user = 'cache.user';
  static const String beneficiaries = 'cache.beneficiaries';
  static const String topUpOptions = 'cache.top_up_options';
  static const String transactionsFirstPage = 'cache.transactions.first_page';
}
