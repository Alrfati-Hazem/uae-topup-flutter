part of 'top_up_cubit.dart';

@freezed
sealed class TopUpState with _$TopUpState {
  const TopUpState._();

  const factory TopUpState({
    User? user,
    Beneficiary? beneficiary,
    @Default([]) List<Money> options,
    @Default(BaseStatus.initial()) BaseStatus<void> optionsStatus,
    @Default(false) bool optionsFromCache,
    TopUpLimits? limits,

    @Default({}) Map<Money, TopUpQuote> quotes,
    Money? selectedAmount,
    String? idempotencyKey,
    @Default(BaseStatus.initial()) BaseStatus<TopUpReceipt> submitStatus,
  }) = _TopUpState;

  TopUpQuote? get selectedQuote =>
      selectedAmount == null ? null : quotes[selectedAmount];

  bool get isSubmitting => submitStatus.isLoading;

  bool get canSubmit => !isSubmitting && (selectedQuote?.isAllowed ?? false);
}
