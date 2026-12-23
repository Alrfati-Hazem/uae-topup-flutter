import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../../../../core/entities/money.dart';
import '../../../../../core/models/base_status.dart';
import '../../../../../core/network/api_result.dart';
import '../../../../account/domain/entities/user.dart';
import '../../../../beneficiaries/domain/entities/beneficiary.dart';
import '../../../domain/entities/top_up_limits.dart';
import '../../../domain/entities/top_up_quote.dart';
import '../../../domain/entities/top_up_receipt.dart';
import '../../../domain/policies/top_up_policy.dart';
import '../../../domain/usecases/get_top_up_options_use_case.dart';
import '../../../domain/usecases/perform_top_up_use_case.dart';

part 'top_up_cubit.freezed.dart';
part 'top_up_state.dart';

@injectable
class TopUpCubit extends Cubit<TopUpState> {
  final GetTopUpOptionsUseCase _getTopUpOptionsUseCase;
  final PerformTopUpUseCase _performTopUpUseCase;
  final TopUpPolicy _topUpPolicy;
  final Uuid _uuid;

  TopUpCubit(
    this._getTopUpOptionsUseCase,
    this._performTopUpUseCase,
    this._topUpPolicy,
    this._uuid,
  ) : super(const TopUpState());

  Future<void> init({
    required User user,
    required Beneficiary beneficiary,
  }) async {
    emit(_withQuotes(state.copyWith(user: user, beneficiary: beneficiary)));
    await loadOptions();
  }

  void updateContext({User? user, Beneficiary? beneficiary}) {
    if (user == null && beneficiary == null) return;
    emit(
      _withQuotes(
        state.copyWith(
          user: user ?? state.user,
          beneficiary: beneficiary ?? state.beneficiary,
        ),
      ),
    );
  }

  Future<void> loadOptions() async {
    if (state.optionsStatus.isLoading) return;
    emit(state.copyWith(optionsStatus: const BaseStatus.loading()));

    final result = await _getTopUpOptionsUseCase();
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final response):
        emit(
          _withQuotes(
            state.copyWith(
              optionsStatus: const BaseStatus.success(),
              options: response.data,
              optionsFromCache: response.isFromCache,
            ),
          ),
        );
      case ApiFailure(:final error):
        emit(state.copyWith(optionsStatus: BaseStatus.failure(error)));
    }
  }

  void selectAmount(Money amount) {
    if (state.submitStatus.isLoading) return;
    if (!(state.quotes[amount]?.isAllowed ?? false)) return;
    if (amount == state.selectedAmount) return;
    emit(
      state.copyWith(
        selectedAmount: amount,
        idempotencyKey: null,
        submitStatus: const BaseStatus.initial(),
      ),
    );
  }

  Future<void> submit() async {
    final user = state.user;
    final beneficiary = state.beneficiary;
    final amount = state.selectedAmount;
    if (user == null || beneficiary == null || amount == null) return;
    if (!state.canSubmit) return;

    final idempotencyKey = state.idempotencyKey ?? _uuid.v4();
    emit(
      state.copyWith(
        idempotencyKey: idempotencyKey,
        submitStatus: const BaseStatus.loading(),
      ),
    );

    final result = await _performTopUpUseCase(
      PerformTopUpParams(
        user: user,
        beneficiary: beneficiary,
        amount: amount,
        idempotencyKey: idempotencyKey,
      ),
    );
    if (isClosed) return;

    switch (result) {
      case ApiSuccess(:final response):
        final receipt = response.data;
        emit(
          _withQuotes(
            state.copyWith(
              user: receipt.user,
              beneficiary: receipt.beneficiary,
              selectedAmount: null,
              idempotencyKey: null,
              submitStatus: BaseStatus.success(receipt),
            ),
          ),
        );
      case ApiFailure(:final error):
        emit(state.copyWith(submitStatus: BaseStatus.failure(error)));
    }
  }

  TopUpState _withQuotes(TopUpState next) {
    final user = next.user;
    final beneficiary = next.beneficiary;
    if (user == null || beneficiary == null) return next;

    final quotes = {
      for (final amount in next.options)
        amount: _topUpPolicy.quote(
          user: user,
          beneficiary: beneficiary,
          amount: amount,
        ),
    };
    final selected = next.selectedAmount;
    final keepSelection =
        selected != null && (quotes[selected]?.isAllowed ?? false);

    return next.copyWith(
      limits: _topUpPolicy.limitsFor(user: user, beneficiary: beneficiary),
      quotes: quotes,
      selectedAmount: keepSelection ? selected : null,
    );
  }
}
