import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/bloc/connectivity/connectivity_cubit.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/entities/app_base_error.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/routes/app_router.gr.dart';
import '../../../../core/widgets/app_base_screen.dart';
import '../../../../core/widgets/app_empty_view.dart';
import '../../../../core/widgets/app_primary_button.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../account/presentation/bloc/user/user_cubit.dart';
import '../../../beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';
import '../bloc/top_up/top_up_cubit.dart';
import '../widgets/amount_options_grid.dart';
import '../widgets/confirm_top_up_sheet.dart';
import '../widgets/top_up_limits_card.dart';
import '../widgets/top_up_summary_card.dart';

@RoutePage()
class TopUpPage extends StatelessWidget implements AutoRouteWrapper {
  final String beneficiaryId;

  const TopUpPage({super.key, required this.beneficiaryId});

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (context) {
        final cubit = getIt<TopUpCubit>();
        final user = context.read<UserCubit>().state.user;
        final beneficiary = context.read<BeneficiariesCubit>().findById(
          beneficiaryId,
        );
        if (user != null && beneficiary != null) {
          cubit.init(user: user, beneficiary: beneficiary);
        }
        return cubit;
      },
      child: this,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<UserCubit, UserState>(
          listenWhen: (previous, current) => previous.user != current.user,
          listener: (context, state) =>
              context.read<TopUpCubit>().updateContext(user: state.user),
        ),
        BlocListener<BeneficiariesCubit, BeneficiariesState>(
          listenWhen: (previous, current) =>
              previous.beneficiaries != current.beneficiaries,
          listener: (context, state) =>
              context.read<TopUpCubit>().updateContext(
                beneficiary: context.read<BeneficiariesCubit>().findById(
                  beneficiaryId,
                ),
              ),
        ),
        BlocListener<TopUpCubit, TopUpState>(
          listenWhen: (previous, current) =>
              previous.submitStatus != current.submitStatus,
          listener: _onSubmitStatusChanged,
        ),
      ],
      child: BlocBuilder<TopUpCubit, TopUpState>(
        buildWhen: (previous, current) =>
            (previous.user == null) != (current.user == null) ||
            (previous.beneficiary == null) != (current.beneficiary == null),
        builder: (context, state) {
          if (state.user == null || state.beneficiary == null) {
            return AppBaseScreen(
              title: LocaleKeys.topUp_title.tr(),
              body: Center(
                child: AppEmptyView(
                  icon: Icons.person_off_rounded,
                  title: LocaleKeys.topUp_beneficiaryUnavailable.tr(),
                  message: '',
                ),
              ),
            );
          }
          return AppBaseScreen(
            title: LocaleKeys.topUp_title.tr(),
            body: const _TopUpBody(),
            bottomAction: const _SubmitBar(),
          );
        },
      ),
    );
  }

  void _onSubmitStatusChanged(BuildContext context, TopUpState state) {
    switch (state.submitStatus) {
      case Success(:final data?):
        context.read<UserCubit>().applyTopUpReceipt(data);
        context.read<BeneficiariesCubit>().upsert(data.beneficiary);
        context.router.replace(TopUpSuccessRoute(receipt: data));
      case Failure(:final error):
        AppToast.showError(context, error);
        if (error?.type == AppErrorType.validation) {
          context.read<UserCubit>().load();
          context.read<BeneficiariesCubit>().load();
        }
      default:
        break;
    }
  }
}

class _TopUpBody extends StatelessWidget {
  const _TopUpBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: AppPadding.pageInsets,
      children: [
        BlocBuilder<TopUpCubit, TopUpState>(
          buildWhen: (previous, current) =>
              previous.limits != current.limits ||
              previous.beneficiary != current.beneficiary ||
              previous.user?.balance != current.user?.balance,
          builder: (context, state) {
            final limits = state.limits;
            if (limits == null) return const SizedBox.shrink();
            return TopUpLimitsCard(
              beneficiary: state.beneficiary!,
              limits: limits,
              balance: state.user!.balance,
            );
          },
        ),
        SizedBox(height: AppPadding.section),
        SectionHeader(title: LocaleKeys.topUp_chooseAmount.tr()),
        SizedBox(height: 12.h),
        const AmountOptionsGrid(),
        BlocSelector<TopUpCubit, TopUpState, bool>(
          selector: (state) => state.optionsFromCache,
          builder: (context, fromCache) => fromCache
              ? Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    LocaleKeys.topUp_optionsFromCache.tr(),
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        SizedBox(height: AppPadding.section),
        BlocBuilder<TopUpCubit, TopUpState>(
          buildWhen: (previous, current) =>
              previous.selectedQuote != current.selectedQuote,
          builder: (context, state) {
            final quote = state.selectedQuote;
            return AnimatedSwitcher(
              duration: AppDurations.medium,
              child: quote == null
                  ? const SizedBox.shrink()
                  : _RevealOnAppear(
                      key: ValueKey(quote.amount),
                      child: TopUpSummaryCard(quote: quote),
                    ),
            );
          },
        ),
      ],
    );
  }
}

class _RevealOnAppear extends StatefulWidget {
  final Widget child;

  const _RevealOnAppear({super.key, required this.child});

  @override
  State<_RevealOnAppear> createState() => _RevealOnAppearState();
}

class _RevealOnAppearState extends State<_RevealOnAppear> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: AppDurations.medium,
        curve: Curves.easeOutCubic,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _SubmitBar extends StatelessWidget {
  const _SubmitBar();

  Future<void> _confirmAndSubmit(BuildContext context) async {
    final cubit = context.read<TopUpCubit>();
    final quote = cubit.state.selectedQuote;
    final beneficiary = cubit.state.beneficiary;
    if (quote == null || beneficiary == null) return;

    final confirmed = await showConfirmTopUpSheet(
      context,
      beneficiary: beneficiary,
      quote: quote,
    );
    if (confirmed) await cubit.submit();
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = context.select(
      (ConnectivityCubit cubit) => cubit.state.isOnline,
    );
    return BlocBuilder<TopUpCubit, TopUpState>(
      buildWhen: (previous, current) =>
          previous.canSubmit != current.canSubmit ||
          previous.isSubmitting != current.isSubmitting ||
          previous.selectedAmount != current.selectedAmount,
      builder: (context, state) {
        final amount = state.selectedAmount;
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!isOnline)
              Padding(
                padding: EdgeInsets.only(bottom: 8.h),
                child: Text(
                  LocaleKeys.offline_actionNeedsConnection.tr(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: context.colorScheme.error,
                  ),
                ),
              ),
            AppPrimaryButton(
              label: amount == null
                  ? LocaleKeys.topUp_selectAmount.tr()
                  : LocaleKeys.topUp_submit.tr(args: [amount.formatCompact()]),
              isLoading: state.isSubmitting,
              onPressed: state.canSubmit && isOnline
                  ? () => _confirmAndSubmit(context)
                  : null,
            ),
          ],
        );
      },
    );
  }
}
