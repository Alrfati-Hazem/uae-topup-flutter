part of 'add_beneficiary_cubit.dart';

@freezed
sealed class AddBeneficiaryState with _$AddBeneficiaryState {
  const AddBeneficiaryState._();

  const factory AddBeneficiaryState({
    @Default('') String nickname,
    @Default('') String phoneNumber,
    @Default([]) List<Beneficiary> existingBeneficiaries,
    @Default(false) bool showErrors,
    @Default(BaseStatus.initial()) BaseStatus<Beneficiary> submitStatus,
  }) = _AddBeneficiaryState;

  NicknameError? get nicknameError =>
      BeneficiaryValidator.validateNickname(nickname);

  PhoneNumberError? get phoneNumberError =>
      BeneficiaryValidator.validatePhoneNumber(
        phoneNumber,
        existingBeneficiaries: existingBeneficiaries,
      );

  bool get isFormValid => nicknameError == null && phoneNumberError == null;

  NicknameError? get visibleNicknameError => showErrors ? nicknameError : null;

  PhoneNumberError? get visiblePhoneNumberError =>
      showErrors || phoneNumberError == PhoneNumberError.duplicate
      ? phoneNumberError
      : null;
}
