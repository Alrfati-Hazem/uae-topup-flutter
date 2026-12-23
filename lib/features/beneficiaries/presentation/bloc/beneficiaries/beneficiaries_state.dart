part of 'beneficiaries_cubit.dart';

@freezed
sealed class BeneficiariesState with _$BeneficiariesState {
  const BeneficiariesState._();

  const factory BeneficiariesState({
    @Default(BaseStatus.initial()) BaseStatus<void> status,
    @Default([]) List<Beneficiary> beneficiaries,
    @Default(false) bool isFromCache,
    @Default({}) Set<String> removingIds,

    @Default(BaseStatus.initial()) BaseStatus<Beneficiary> removeStatus,
  }) = _BeneficiariesState;

  bool get hasLoaded => status.isSuccess || beneficiaries.isNotEmpty;

  bool get isInitialLoading =>
      !hasLoaded && (status.isInitial || status.isLoading);

  int get activeCount => beneficiaries.length;

  bool get canAddMore => activeCount < TopUpRules.maxActiveBeneficiaries;
}
