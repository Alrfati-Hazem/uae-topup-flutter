import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import 'offline_banner.dart';
import 'responsive_center.dart';

class AppBaseScreen extends StatelessWidget {
  final String? title;
  final List<Widget>? actions;
  final Widget body;
  final Widget? bottomAction;
  final Widget? floatingActionButton;
  final bool showOfflineBanner;

  const AppBaseScreen({
    super.key,
    required this.body,
    this.title,
    this.actions,
    this.bottomAction,
    this.floatingActionButton,
    this.showOfflineBanner = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: title == null
            ? null
            : AppBar(title: Text(title!), actions: actions),
        body: Column(
          children: [
            if (showOfflineBanner) const OfflineBanner(),
            Expanded(child: ResponsiveCenter(child: body)),
          ],
        ),
        bottomNavigationBar: bottomAction == null
            ? null
            : _BottomActionBar(child: bottomAction!),
        floatingActionButton: floatingActionButton,
      ),
    );
  }
}

class _BottomActionBar extends StatelessWidget {
  final Widget child;

  const _BottomActionBar({required this.child});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 8,
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        top: false,
        child: ResponsiveCenter(
          heightFactor: 1,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: child,
          ),
        ),
      ),
    );
  }
}
