part of 'sign_in_cubit.dart';

enum SignInPhoneError { empty, invalid }

@freezed
sealed class SignInState with _$SignInState {
  const SignInState._();

  const factory SignInState({
    @Default('') String phoneNumber,
    @Default('') String password,
    @Default(false) bool showErrors,
    @Default(BaseStatus.initial()) BaseStatus<void> status,
    String? demoPhoneNumber,
  }) = _SignInState;

  SignInPhoneError? get phoneNumberError {
    if (phoneNumber.trim().isEmpty) return SignInPhoneError.empty;
    if (!UaePhoneNumber.isValid(phoneNumber)) return SignInPhoneError.invalid;
    return null;
  }

  bool get isPasswordMissing => password.isEmpty;

  SignInPhoneError? get visiblePhoneNumberError =>
      showErrors ? phoneNumberError : null;

  bool get showPasswordError => showErrors && isPasswordMissing;

  bool get isSubmitting => status.isLoading;

  bool get isSigningInWithForm => isSubmitting && demoPhoneNumber == null;
}
