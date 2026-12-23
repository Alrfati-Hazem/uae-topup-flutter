import 'package:flutter/services.dart';

class UaeMobileInputFormatter extends TextInputFormatter {
  const UaeMobileInputFormatter();

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('00971')) {
      digits = digits.substring(5);
    } else if (digits.startsWith('971') && digits.length > 9) {
      digits = digits.substring(3);
    }
    final maxLength = digits.startsWith('0') ? 10 : 9;
    if (digits.length > maxLength) digits = digits.substring(0, maxLength);

    return TextEditingValue(
      text: digits,
      selection: TextSelection.collapsed(offset: digits.length),
    );
  }
}
