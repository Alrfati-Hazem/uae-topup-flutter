import 'package:money2/money2.dart';

export 'package:money2/money2.dart' show Money;

abstract final class Aed {
  static final Currency currency = Currency.create(
    'AED',
    2,
    pattern: 'CCC #,##0.00',
  );

  static final Money zero = fils(0);

  static Money of(int aed) => fils(aed * 100);

  static Money fils(int fils) => Money.fromIntWithCurrency(fils, currency);

  static Money fromNum(num aed) => Money.fromNumWithCurrency(aed, currency);

  static Money min(Money a, Money b) => a <= b ? a : b;

  static Money sum(Iterable<Money> values) =>
      values.fold(zero, (total, value) => total + value);
}

extension AedMoneyX on Money {
  int get fils => minorUnits.toInt();

  double get aed => fils / 100;

  bool get hasFils => fils % 100 != 0;

  Money clampToZero() => isNegative ? Aed.zero : this;
}
