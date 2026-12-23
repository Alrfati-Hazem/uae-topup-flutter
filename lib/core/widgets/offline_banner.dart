import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../gen/translations/locale_keys.g.dart';
import '../bloc/connectivity/connectivity_cubit.dart';
import '../constants/app_constants.dart';
import '../extensions/context.dart';

class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final isOnline = context.select(
      (ConnectivityCubit cubit) => cubit.state.isOnline,
    );
    final colors = context.appColors;

    return AnimatedSize(
      duration: AppDurations.medium,
      curve: Curves.easeOutCubic,
      child: isOnline
          ? const SizedBox(width: double.infinity)
          : Semantics(
              liveRegion: true,
              child: Material(
                color: colors.warningContainer,
                child: SafeArea(
                  top: false,
                  bottom: false,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppPadding.page,
                      vertical: 10.h,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.cloud_off_rounded,
                          size: 20.r,
                          color: colors.onWarningContainer,
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            LocaleKeys.offline_banner.tr(),
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: colors.onWarningContainer,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
