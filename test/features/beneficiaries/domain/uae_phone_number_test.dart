import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/features/beneficiaries/domain/validators/uae_phone_number.dart';

void main() {
  group('UaePhoneNumber.normalize', () {
    const expected = '+971501234567';

    for (final input in [
      '0501234567',
      '501234567',
      '+971501234567',
      '+971 50 123 4567',
      '00971501234567',
      '971-50-123-4567',
      ' (050) 123 4567 ',
    ]) {
      test('accepts "$input"', () {
        expect(UaePhoneNumber.normalize(input), expected);
      });
    }

    for (final prefix in ['50', '52', '53', '54', '55', '56', '58']) {
      test('accepts mobile prefix 0$prefix', () {
        expect(UaePhoneNumber.isValid('0${prefix}1234567'), isTrue);
      });
    }

    for (final input in [
      '',
      '051234567',
      '043456789',
      '05012345',
      '05012345678',
      '+966501234567',
      '05O1234567',
      '0501234567x',
      'abc',
    ]) {
      test('rejects "$input"', () {
        expect(UaePhoneNumber.normalize(input), isNull);
      });
    }
  });

  test('format groups the digits for display', () {
    expect(UaePhoneNumber.format('+971501234567'), '+971 50 123 4567');
    expect(UaePhoneNumber.format('not a number'), 'not a number');
  });
}
