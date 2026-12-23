import '../../gen/translations/locale_keys.g.dart';

class TopUpErrorCodes {
  const TopUpErrorCodes._();

  static const String insufficientBalance = 'INSUFFICIENT_BALANCE';
  static const String beneficiaryMonthlyLimitExceeded =
      'BENEFICIARY_MONTHLY_LIMIT_EXCEEDED';
  static const String monthlyLimitExceeded = 'MONTHLY_LIMIT_EXCEEDED';
  static const String invalidAmount = 'INVALID_AMOUNT';
  static const String beneficiaryLimitReached = 'BENEFICIARY_LIMIT_REACHED';
  static const String beneficiaryNotFound = 'BENEFICIARY_NOT_FOUND';
  static const String beneficiaryInactive = 'BENEFICIARY_INACTIVE';
  static const String duplicateBeneficiary = 'DUPLICATE_BENEFICIARY';
  static const String invalidNickname = 'INVALID_NICKNAME';
  static const String invalidPhoneNumber = 'INVALID_PHONE_NUMBER';
  static const String serviceUnavailable = 'SERVICE_UNAVAILABLE';
  static const String invalidCredentials = 'INVALID_CREDENTIALS';
  static const String unauthorized = 'UNAUTHORIZED';
}

const Map<String, String> topUpErrorMessages = {
  TopUpErrorCodes.insufficientBalance:
      LocaleKeys.errors_codes_insufficientBalance,
  TopUpErrorCodes.beneficiaryMonthlyLimitExceeded:
      LocaleKeys.errors_codes_beneficiaryMonthlyLimitExceeded,
  TopUpErrorCodes.monthlyLimitExceeded:
      LocaleKeys.errors_codes_monthlyLimitExceeded,
  TopUpErrorCodes.invalidAmount: LocaleKeys.errors_codes_invalidAmount,
  TopUpErrorCodes.beneficiaryLimitReached:
      LocaleKeys.errors_codes_beneficiaryLimitReached,
  TopUpErrorCodes.beneficiaryNotFound:
      LocaleKeys.errors_codes_beneficiaryNotFound,
  TopUpErrorCodes.beneficiaryInactive:
      LocaleKeys.errors_codes_beneficiaryInactive,
  TopUpErrorCodes.duplicateBeneficiary:
      LocaleKeys.errors_codes_duplicateBeneficiary,
  TopUpErrorCodes.invalidNickname: LocaleKeys.errors_codes_invalidNickname,
  TopUpErrorCodes.invalidPhoneNumber:
      LocaleKeys.errors_codes_invalidPhoneNumber,
  TopUpErrorCodes.serviceUnavailable:
      LocaleKeys.errors_codes_serviceUnavailable,
  TopUpErrorCodes.invalidCredentials:
      LocaleKeys.errors_codes_invalidCredentials,
  TopUpErrorCodes.unauthorized: LocaleKeys.errors_codes_unauthorized,
};
