import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/routes/app_router.gr.dart';
import '../../../../core/widgets/app_empty_view.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../core/widgets/app_toast.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../../account/presentation/bloc/user/user_cubit.dart';
import '../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../../beneficiaries/presentation/bloc/beneficiaries/beneficiaries_cubit.dart';
import '../../../beneficiaries/presentation/widgets/add_beneficiary_sheet.dart';
import '../../../beneficiaries/presentation/widgets/beneficiary_card.dart';
import '../../../beneficiaries/presentation/widgets/remove_beneficiary_dialog.dart';
import '../../../top_up/domain/policies/top_up_policy.dart';
import '../../../top_up/domain/policies/top_up_rules.dart';
import 'skeleton_placeholders.dart';

class BeneficiariesSection extends StatelessWidget {
  const BeneficiariesSection({super.key});

  Future<void> _addBeneficiary(BuildContext context) async {
    final cubit = context.read<BeneficiariesCubit>();
    if (!cubit.state.canAddMore) {
      AppToast.showInfo(
        context,
        LocaleKeys.home_maxBeneficiariesReached.tr(
          args: ['${TopUpRules.maxActiveBeneficiaries}'],
        ),
      );
      return;
    }

    final created = await showAddBeneficiarySheet(
      context,
      existingBeneficiaries: cubit.state.beneficiaries,
    );
    if (created == null || !context.mounted) return;
    cubit.upsert(created);
    AppToast.showSuccess(
      context,
      LocaleKeys.beneficiaries_added.tr(args: [created.nickname]),
    );
  }

  Future<void> _removeBeneficiary(
    BuildContext context,
    Beneficiary beneficiary,
  ) async {
    final cubit = context.read<BeneficiariesCubit>();
    final confirmed = await showRemoveBeneficiaryDialog(context, beneficiary);
    if (confirmed) await cubit.remove(beneficiary.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<BeneficiariesCubit, BeneficiariesState>(
      listenWhen: (previous, current) =>
          previous.removeStatus != current.removeStatus,
      listener: _showRemoveResult,
      builder: (context, state) {
        final header = SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.only(bottom: 12.h),
            child: _Header(
              state: state,
              onAdd: () => _addBeneficiary(context),
            ),
          ),
        );

        final Widget content;
        if (state.isInitialLoading) {
          content = const _BeneficiariesSkeleton();
        } else if (!state.hasLoaded && state.status.isFailure) {
          content = SliverToBoxAdapter(
            child: AppErrorView(
              error: state.status.errorOrNull,
              onRetry: context.read<BeneficiariesCubit>().load,
            ),
          );
        } else if (state.beneficiaries.isEmpty) {
          content = SliverToBoxAdapter(
            child: AppEmptyView(
              icon: Icons.group_add_rounded,
              title: LocaleKeys.beneficiaries_emptyTitle.tr(),
              message: LocaleKeys.beneficiaries_emptyMessage.tr(),
              action: FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: Size(0, 48.h)),
                onPressed: () => _addBeneficiary(context),
                icon: const Icon(Icons.add_rounded),
                label: Text(LocaleKeys.addBeneficiary_title.tr()),
              ),
            ),
          );
        } else {
          content = _BeneficiariesList(
            beneficiaries: state.beneficiaries,
            removingIds: state.removingIds,
            onRemove: (beneficiary) => _removeBeneficiary(context, beneficiary),
          );
        }

        return SliverMainAxisGroup(slivers: [header, content]);
      },
    );
  }
}

class _Header extends StatelessWidget {
  final BeneficiariesState state;
  final VoidCallback onAdd;

  const _Header({required this.state, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final canAdd = state.hasLoaded && state.canAddMore;
    return SectionHeader(
      title: LocaleKeys.home_beneficiariesTitle.tr(),
      subtitle: state.hasLoaded
          ? (state.canAddMore
                ? LocaleKeys.home_beneficiariesCount.tr(
                    namedArgs: {
                      'count': '${state.activeCount}',
                      'max': '${TopUpRules.maxActiveBeneficiaries}',
                    },
                  )
                : LocaleKeys.home_maxBeneficiariesReached.tr(
                    args: ['${TopUpRules.maxActiveBeneficiaries}'],
                  ))
          : null,
      trailing: state.hasLoaded
          ? TextButton.icon(
              onPressed: onAdd,
              style: canAdd
                  ? null
                  : TextButton.styleFrom(
                      foregroundColor: Theme.of(context).disabledColor,
                    ),
              icon: const Icon(Icons.add_rounded),
              label: Text(LocaleKeys.home_addBeneficiary.tr()),
            )
          : null,
    );
  }
}

class _BeneficiariesList extends StatelessWidget {
  final List<Beneficiary> beneficiaries;
  final Set<String> removingIds;
  final ValueChanged<Beneficiary> onRemove;

  const _BeneficiariesList({
    required this.beneficiaries,
    required this.removingIds,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isVerified = context.select(
      (UserCubit cubit) => cubit.state.user?.isVerified ?? false,
    );
    final monthlyLimit = getIt<TopUpPolicy>().beneficiaryMonthlyLimit(
      isVerified: isVerified,
    );

    return SliverList.separated(
      itemCount: beneficiaries.length,
      separatorBuilder: (_, _) => SizedBox(height: 12.h),
      itemBuilder: (context, index) {
        final beneficiary = beneficiaries[index];
        return BeneficiaryCard(
          key: ValueKey(beneficiary.id),
          beneficiary: beneficiary,
          monthlyLimit: monthlyLimit,
          isRemoving: removingIds.contains(beneficiary.id),
          onTopUp: () =>
              context.router.push(TopUpRoute(beneficiaryId: beneficiary.id)),
          onRemove: () => onRemove(beneficiary),
        );
      },
    );
  }
}

class _BeneficiariesSkeleton extends StatelessWidget {
  const _BeneficiariesSkeleton();

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Skeletonizer(
        child: Column(
          children: [
            for (final beneficiary in SkeletonPlaceholders.beneficiaries) ...[
              BeneficiaryCard(
                beneficiary: beneficiary,
                monthlyLimit: TopUpRules.unverifiedBeneficiaryMonthlyLimit,
              ),
              SizedBox(height: 12.h),
            ],
          ],
        ),
      ),
    );
  }
}

void _showRemoveResult(BuildContext context, BeneficiariesState state) {
  switch (state.removeStatus) {
    case Success(:final data?):
      AppToast.showSuccess(
        context,
        LocaleKeys.beneficiaries_removed.tr(args: [data.nickname]),
      );
    case Failure(:final error):
      AppToast.showError(context, error);
    default:
      break;
  }
}
