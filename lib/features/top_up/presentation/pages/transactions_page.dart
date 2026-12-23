import 'package:auto_route/auto_route.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/entities/app_base_error.dart';
import '../../../../core/entities/money.dart';
import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/date_time.dart';
import '../../../../core/extensions/money_format.dart';
import '../../../../core/widgets/app_base_screen.dart';
import '../../../../core/widgets/app_empty_view.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../../../gen/translations/locale_keys.g.dart';
import '../../domain/entities/top_up_transaction.dart';
import '../bloc/transactions/transactions_cubit.dart';
import '../utils/transaction_groups.dart';
import '../widgets/transaction_details_sheet.dart';
import '../widgets/transaction_tile.dart';

@RoutePage()
class TransactionsPage extends StatelessWidget implements AutoRouteWrapper {
  const TransactionsPage({super.key});

  @override
  Widget wrappedRoute(BuildContext context) => BlocProvider(
    create: (_) => getIt<TransactionsCubit>(),
    child: this,
  );

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<TransactionsCubit>();

    return AppBaseScreen(
      title: LocaleKeys.transactions_title.tr(),
      body: RefreshIndicator(
        onRefresh: cubit.refresh,
        child: PagingListener<int, TopUpTransaction>(
          controller: cubit.pagingController,
          builder: (context, pagingState, fetchNextPage) {
            return PagedListView<int, TopUpTransaction>(
              state: pagingState,
              fetchNextPage: fetchNextPage,
              padding: EdgeInsets.symmetric(
                horizontal: AppPadding.page,
                vertical: 8.h,
              ),
              physics: const AlwaysScrollableScrollPhysics(),
              builderDelegate: PagedChildBuilderDelegate<TopUpTransaction>(
                itemBuilder: (context, transaction, index) {
                  final items = pagingState.items ?? const [];
                  final hasMore = pagingState.hasNextPage;
                  final startsDay = TransactionGroups.startsDay(items, index);
                  return Column(
                    key: ValueKey(transaction.id),
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (TransactionGroups.startsMonth(items, index))
                        _MonthHeader(
                          date: transaction.createdAt,
                          pastMonthTotal: TransactionGroups.monthTotal(
                            items,
                            index,
                            hasMore: hasMore,
                          ),
                          isFirst: index == 0,
                        ),
                      if (startsDay) _DayHeader(date: transaction.createdAt),
                      TransactionTile(
                        transaction: transaction,
                        isFirstInGroup: startsDay,
                        isLastInGroup: TransactionGroups.endsDay(
                          items,
                          index,
                          hasMore: hasMore,
                        ),
                        onTap: () => showTransactionDetailsSheet(
                          context,
                          transaction: transaction,
                        ),
                      ),
                    ],
                  );
                },
                firstPageProgressIndicatorBuilder: (_) =>
                    const _TransactionsSkeleton(),
                firstPageErrorIndicatorBuilder: (_) => AppErrorView(
                  error: pagingState.error is AppBaseError
                      ? pagingState.error! as AppBaseError
                      : null,
                  onRetry: cubit.pagingController.refresh,
                ),
                newPageErrorIndicatorBuilder: (_) => _NewPageError(
                  onRetry: fetchNextPage,
                ),
                noItemsFoundIndicatorBuilder: (_) => AppEmptyView(
                  icon: Icons.receipt_long_rounded,
                  title: LocaleKeys.transactions_emptyTitle.tr(),
                  message: LocaleKeys.transactions_emptyMessage.tr(),
                ),
                noMoreItemsIndicatorBuilder: (_) => Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.h),
                  child: Text(
                    LocaleKeys.transactions_noMore.tr(),
                    textAlign: TextAlign.center,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MonthHeader extends StatelessWidget {
  final DateTime date;
  final Money? pastMonthTotal;
  final bool isFirst;

  const _MonthHeader({
    required this.date,
    required this.pastMonthTotal,
    required this.isFirst,
  });

  @override
  Widget build(BuildContext context) {
    final isCurrentMonth = date.isSameMonthAs(DateTime.now());
    final total = pastMonthTotal;
    return Padding(
      padding: EdgeInsets.only(top: isFirst ? 8.h : 28.h, bottom: 2.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                date.formatMonthYear(context.locale.toLanguageTag()),
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.primary,
                ),
              ),
            ),
          ),
          if (!isCurrentMonth && total != null)
            Text(
              LocaleKeys.transactions_monthTotal.tr(
                namedArgs: {'total': total.formatCompact()},
              ),
              style: context.textTheme.bodySmall,
            ),
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  final DateTime date;

  const _DayHeader({required this.date});

  @override
  Widget build(BuildContext context) {
    final label = switch (TransactionGroups.dayKind(date, DateTime.now())) {
      DayKind.today => LocaleKeys.transactions_today.tr(),
      DayKind.yesterday => LocaleKeys.transactions_yesterday.tr(),
      DayKind.other => date.formatDayMonth(context.locale.toLanguageTag()),
    };
    return Padding(
      padding: EdgeInsetsDirectional.only(start: 4.w, top: 14.h, bottom: 8.h),
      child: Semantics(
        header: true,
        child: Text(
          label,
          style: context.textTheme.labelLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

class _NewPageError extends StatelessWidget {
  final VoidCallback onRetry;

  const _NewPageError({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onRetry,
      borderRadius: BorderRadius.circular(AppRadius.medium),
      child: Padding(
        padding: EdgeInsets.all(16.r),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.refresh_rounded, color: context.colorScheme.error),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                LocaleKeys.transactions_loadMoreError.tr(),
                style: TextStyle(color: context.colorScheme.error),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TransactionsSkeleton extends StatelessWidget {
  const _TransactionsSkeleton();

  static final _placeholder = TopUpTransaction(
    id: 'skeleton',
    beneficiaryId: 'skeleton',
    beneficiaryNickname: 'Beneficiary name',
    phoneNumber: '+971500000000',
    amount: Aed.of(50),
    fee: Aed.of(3),
    total: Aed.of(53),
    status: TopUpTransactionStatus.success,
    createdAt: DateTime(2026),
  );

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      child: Padding(
        padding: EdgeInsets.only(top: 16.h),
        child: Column(
          children: List.generate(
            8,
            (i) => TransactionTile(
              transaction: _placeholder,
              isFirstInGroup: i == 0,
              isLastInGroup: i == 7,
            ),
          ),
        ),
      ),
    );
  }
}
