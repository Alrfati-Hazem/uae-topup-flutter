import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/bloc/connectivity/connectivity_cubit.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/routes/app_router.gr.dart';
import '../../../../core/widgets/app_base_screen.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../account/presentation/bloc/user/user_cubit.dart';
import '../../../auth/presentation/bloc/auth/auth_cubit.dart';
import '../../../auth/presentation/widgets/sign_out_dialog.dart';
import '../../../beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';
import '../../../dev_tools/presentation/widgets/dev_tools_sheet.dart';
import '../widgets/balance_card.dart';
import '../widgets/beneficiaries_section.dart';
import '../widgets/home_menu.dart';
import '../widgets/skeleton_placeholders.dart';

@RoutePage()
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _refresh(BuildContext context) => Future.wait([
    context.read<UserCubit>().load(),
    context.read<BeneficiariesCubit>().load(),
  ]);

  Future<void> _signOut(BuildContext context) async {
    final authCubit = context.read<AuthCubit>();
    if (await showSignOutDialog(context)) await authCubit.signOut();
  }

  void _toggleLanguage(BuildContext context) {
    final isArabic = context.locale.languageCode == 'ar';
    context.setLocale(Locale(isArabic ? 'en' : 'ar'));
  }

  @override
  Widget build(BuildContext context) {
    return AppBaseScreen(
      title: LocaleKeys.app_title.tr(),
      actions: [
        IconButton(
          tooltip: LocaleKeys.home_history.tr(),
          icon: const Icon(Icons.receipt_long_rounded),
          onPressed: () => context.router.push(const TransactionsRoute()),
        ),
        if (getIt<AppConfig>().usesMockApi)
          IconButton(
            tooltip: LocaleKeys.devTools_title.tr(),
            icon: const Icon(Icons.tune_rounded),
            onPressed: () => showDevToolsSheet(context),
          ),
        HomeMenu(
          onToggleLanguage: () => _toggleLanguage(context),
          onSignOut: () => _signOut(context),
        ),
      ],
      body: BlocListener<ConnectivityCubit, ConnectivityState>(
        listenWhen: (previous, current) =>
            current.reconnectCount > previous.reconnectCount,
        listener: (context, _) => _refresh(context),
        child: RefreshIndicator(
          onRefresh: () => _refresh(context),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.page,
                  8.h,
                  AppPadding.page,
                  AppPadding.section,
                ),
                sliver: const SliverToBoxAdapter(child: _AccountSection()),
              ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  AppPadding.page,
                  0,
                  AppPadding.page,
                  AppPadding.section,
                ),
                sliver: const BeneficiariesSection(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountSection extends StatelessWidget {
  const _AccountSection();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, state) {
        final user = state.user;

        if (user == null && state.status.isFailure) {
          return Card(
            child: AppErrorView(
              error: state.status.errorOrNull,
              onRetry: context.read<UserCubit>().load,
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Skeletonizer(
              enabled: user == null,
              child: Text(
                LocaleKeys.home_greeting.tr(
                  args: [
                    (user ?? SkeletonPlaceholders.user).name.split(' ').first,
                  ],
                ),
                style: context.textTheme.headlineSmall,
              ),
            ),
            SizedBox(height: 16.h),
            Skeletonizer(
              enabled: user == null,
              child: BalanceCard(user: user ?? SkeletonPlaceholders.user),
            ),
            if (state.isFromCache) const _StaleDataNote(),
          ],
        );
      },
    );
  }
}

class _StaleDataNote extends StatelessWidget {
  const _StaleDataNote();

  @override
  Widget build(BuildContext context) {
    final isOnline = context.select(
      (ConnectivityCubit cubit) => cubit.state.isOnline,
    );
    if (!isOnline) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.only(top: 8.h),
      child: Row(
        children: [
          Icon(
            Icons.history_rounded,
            size: 16.r,
            color: context.colorScheme.onSurfaceVariant,
          ),
          SizedBox(width: 6.w),
          Expanded(
            child: Text(
              LocaleKeys.offline_staleData.tr(),
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
