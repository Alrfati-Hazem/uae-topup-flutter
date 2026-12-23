import '../entities/money.dart';

extension MoneyFormatX on Money {
  String formatCompact() => hasFils ? format() : format('CCC #,##0');
}
