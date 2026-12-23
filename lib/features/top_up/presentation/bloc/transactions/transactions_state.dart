part of 'transactions_cubit.dart';

@freezed
sealed class TransactionsState with _$TransactionsState {
  const factory TransactionsState({
    int? totalCount,
    @Default(false) bool isFromCache,
  }) = _TransactionsState;
}
