import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HaloIcon extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color background;

  const HaloIcon({
    super.key,
    required this.icon,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Container(
        width: 104.r,
        height: 104.r,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: background.withValues(alpha: 0.45),
        ),
        child: Container(
          width: 72.r,
          height: 72.r,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, color: background),
          child: Icon(icon, size: 32.r, color: color),
        ),
      ),
    );
  }
}
