import 'package:phone_numbers_parser/phone_numbers_parser.dart';

class UaePhoneNumber {
  const UaePhoneNumber._();

  static const String countryCode = '+971';

  static String? normalize(String input) => _parse(input)?.international;

  static bool isValid(String input) => _parse(input) != null;

  static String? nationalNumber(String input) => _parse(input)?.nsn;

  static String format(String phoneNumber) =>
      _parse(phoneNumber)?.format() ?? phoneNumber;

  static final RegExp _allowedCharacters = RegExp(
    r'^[+\d\s\-().\u0660-\u0669\u06F0-\u06F9]*$',
  );

  static PhoneNumber? _parse(String input) {
    if (!_allowedCharacters.hasMatch(input)) return null;
    try {
      final phone = PhoneNumber.parse(input, destinationCountry: IsoCode.AE);
      final isUaeMobile =
          phone.isoCode == IsoCode.AE &&
          phone.isValid(type: PhoneNumberType.mobile);
      return isUaeMobile ? phone : null;
    } on PhoneNumberException {
      return null;
    }
  }
}
