import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/features/beneficiaries/domain/validators/beneficiary_validator.dart';

import '../../../helpers/fixtures.dart';

void main() {
  group('nickname (AC: max 20 characters)', () {
    test('accepts 1 to 20 characters', () {
      expect(BeneficiaryValidator.validateNickname('M'), isNull);
      expect(BeneficiaryValidator.validateNickname('a' * 20), isNull);
    });

    test('rejects 21 characters', () {
      expect(
        BeneficiaryValidator.validateNickname('a' * 21),
        NicknameError.tooLong,
      );
    });

    test('rejects empty or whitespace only', () {
      expect(BeneficiaryValidator.validateNickname(''), NicknameError.empty);
      expect(BeneficiaryValidator.validateNickname('   '), NicknameError.empty);
    });

    test('ignores surrounding whitespace when counting', () {
      expect(BeneficiaryValidator.validateNickname('  ${'a' * 20}  '), isNull);
    });

    test('counts an emoji or Arabic letter as one character', () {
      expect(BeneficiaryValidator.validateNickname('👨‍👩‍👧' * 20), isNull);
      expect(BeneficiaryValidator.validateNickname('أمي الحبيبة'), isNull);
    });
  });

  group('phone number', () {
    test('rejects invalid numbers', () {
      expect(
        BeneficiaryValidator.validatePhoneNumber('12345'),
        PhoneNumberError.invalid,
      );
      expect(
        BeneficiaryValidator.validatePhoneNumber(''),
        PhoneNumberError.empty,
      );
    });

    test('rejects a number that is already an active beneficiary', () {
      expect(
        BeneficiaryValidator.validatePhoneNumber(
          '050 123 4567',
          existingBeneficiaries: [buildBeneficiary()],
        ),
        PhoneNumberError.duplicate,
      );
    });

    test('allows re-adding a removed (inactive) beneficiary', () {
      expect(
        BeneficiaryValidator.validatePhoneNumber(
          '0501234567',
          existingBeneficiaries: [buildBeneficiary(isActive: false)],
        ),
        isNull,
      );
    });
  });

  group('AC: max 5 active beneficiaries', () {
    test('can add while fewer than 5 are active', () {
      expect(
        BeneficiaryValidator.validateCanAdd(buildBeneficiaries(4)),
        isNull,
      );
    });

    test('cannot add a 6th', () {
      expect(
        BeneficiaryValidator.validateCanAdd(buildBeneficiaries(5)),
        AddBeneficiaryError.limitReached,
      );
    });

    test('inactive beneficiaries do not count', () {
      final beneficiaries = [
        ...buildBeneficiaries(4),
        buildBeneficiary(id: 'old', isActive: false),
      ];
      expect(BeneficiaryValidator.validateCanAdd(beneficiaries), isNull);
    });
  });
}
