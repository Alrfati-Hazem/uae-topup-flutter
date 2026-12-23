import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppScale {
  static const Size designSize = Size(390, 844);
  static const double minScale = 0.85;
  static const double maxScale = 1.15;

  static double scaleFor(Size screen) =>
      (screen.shortestSide / designSize.width).clamp(minScale, maxScale);
}

class AppScreenUtilInit extends StatelessWidget {
  final WidgetBuilder builder;

  const AppScreenUtilInit({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: AppScale.designSize,
      builder: (context, _) {
        _applyUniformScale();
        return builder(context);
      },
    );
  }

  static void _applyUniformScale() {
    final util = ScreenUtil();
    final screen = Size(util.screenWidth, util.screenHeight);
    if (screen.isEmpty) return;
    ScreenUtil.configure(designSize: screen / AppScale.scaleFor(screen));
  }
}
