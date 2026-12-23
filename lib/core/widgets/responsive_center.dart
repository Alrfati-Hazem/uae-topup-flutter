import 'package:material_ui/material_ui.dart';

import '../constants/app_constants.dart';

class ResponsiveCenter extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  final double? heightFactor;

  const ResponsiveCenter({
    super.key,
    required this.child,
    this.maxWidth = AppLayout.maxContentWidth,
    this.heightFactor,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.topCenter,
      heightFactor: heightFactor,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
