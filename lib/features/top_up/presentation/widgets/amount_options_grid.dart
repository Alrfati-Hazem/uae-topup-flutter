import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/entities/money.dart';
import '../../../../core/models/base_status.dart';
import '../../../../core/widgets/app_error_view.dart';
import '../../domain/entities/top_up_quote.dart';
import '../../domain/policies/top_up_rules.dart';
import '../bloc/top_up/top_up_cubit.dart';
import 'amount_option_tile.dart';

class AmountOptionsGrid extends StatelessWidget {
  const AmountOptionsGrid({super.key});

  static SliverGridDelegateWithMaxCrossAxisExtent get _gridDelegate =>
      SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 128.w,
        mainAxisExtent: 72.h,
        crossAxisSpacing: 10.w,
        mainAxisSpacing: 10.h,
      );

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TopUpCubit, TopUpState>(
      buildWhen: (previous, current) =>
          previous.options != current.options ||
          previous.quotes != current.quotes ||
          previous.optionsStatus != current.optionsStatus ||
          previous.selectedAmount != current.selectedAmount ||
          previous.isSubmitting != current.isSubmitting,
      builder: (context, state) {
        final cubit = context.read<TopUpCubit>();

        if (state.options.isEmpty && state.optionsStatus.isFailure) {
          return AppErrorView(
            error: state.optionsStatus.errorOrNull,
            onRetry: cubit.loadOptions,
          );
        }

        if (state.options.isEmpty) {
          return Skeletonizer(child: _grid(_placeholderQuotes, null, null));
        }

        final quotes = [
          for (final amount in state.options) ?state.quotes[amount],
        ];
        return _grid(
          quotes,
          state.selectedAmount,
          state.isSubmitting ? null : cubit.selectAmount,
        );
      },
    );
  }

  Widget _grid(
    List<TopUpQuote> quotes,
    Money? selectedAmount,
    ValueChanged<Money>? onSelect,
  ) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: _gridDelegate,
      itemCount: quotes.length,
      itemBuilder: (context, index) {
        final quote = quotes[index];
        return AmountOptionTile(
          key: ValueKey(quote.amount.fils),
          quote: quote,
          isSelected: quote.amount == selectedAmount,
          onTap: onSelect == null ? null : () => onSelect(quote.amount),
        );
      },
    );
  }

  static final List<TopUpQuote> _placeholderQuotes = [
    for (final amount in TopUpRules.defaultOptions)
      TopUpQuote(
        amount: amount,
        fee: TopUpRules.serviceFee,
        total: amount + TopUpRules.serviceFee,
        balanceAfter: Aed.zero,
        violations: const [],
      ),
  ];
}
