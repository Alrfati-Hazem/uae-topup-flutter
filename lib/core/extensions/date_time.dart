import 'package:intl/intl.dart';

extension DateTimeFormatX on DateTime {
  String formatDateTime(String locale) =>
      DateFormat.yMMMd(locale).add_jm().format(this);

  String formatMonthYear(String locale) =>
      DateFormat.yMMMM(locale).format(this);

  String formatTime(String locale) => DateFormat.jm(locale).format(this);

  String formatDayMonth(String locale) => DateFormat.MMMEd(locale).format(this);

  bool isSameMonthAs(DateTime other) =>
      year == other.year && month == other.month;
}
