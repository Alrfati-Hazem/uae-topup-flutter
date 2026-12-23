import 'package:characters/characters.dart';

import '../../../top_up/domain/policies/top_up_rules.dart';
import '../entities/beneficiary.dart';
import 'uae_phone_number.dart';

enum NicknameError { empty, tooLong }

enum PhoneNumberError { empty, invalid, duplicate }

enum AddBeneficiaryError { limitReached }

class BeneficiaryValidator {
  const BeneficiaryValidator._();

  static NicknameError? validateNickname(String nickname) {
    final trimmed = nickname.trim();
    if (trimmed.isEmpty) return NicknameError.empty;
    if (trimmed.characters.length > TopUpRules.nicknameMaxLength) {
      return NicknameError.tooLong;
    }
    return null;
  }

  static PhoneNumberError? validatePhoneNumber(
    String phoneNumber, {
    Iterable<Beneficiary> existingBeneficiaries = const [],
  }) {
    if (phoneNumber.trim().isEmpty) return PhoneNumberError.empty;
    final normalized = UaePhoneNumber.normalize(phoneNumber);
    if (normalized == null) return PhoneNumberError.invalid;
    final isDuplicate = existingBeneficiaries.any(
      (beneficiary) =>
          beneficiary.isActive && beneficiary.phoneNumber == normalized,
    );
    return isDuplicate ? PhoneNumberError.duplicate : null;
  }

  static AddBeneficiaryError? validateCanAdd(
    Iterable<Beneficiary> existingBeneficiaries,
  ) {
    final activeCount = existingBeneficiaries.where((b) => b.isActive).length;
    return activeCount >= TopUpRules.maxActiveBeneficiaries
        ? AddBeneficiaryError.limitReached
        : null;
  }
}
