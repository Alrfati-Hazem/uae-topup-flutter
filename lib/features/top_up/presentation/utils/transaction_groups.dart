import '../../../../core/entities/money.dart';
import '../../domain/entities/top_up_transaction.dart';

enum DayKind { today, yesterday, other }

abstract final class TransactionGroups {
  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static bool _sameMonth(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month;

  static bool startsDay(List<TopUpTransaction> items, int index) =>
      index == 0 ||
      !_sameDay(items[index - 1].createdAt, items[index].createdAt);

  static bool endsDay(
    List<TopUpTransaction> items,
    int index, {
    required bool hasMore,
  }) {
    if (index == items.length - 1) return !hasMore;
    return !_sameDay(items[index].createdAt, items[index + 1].createdAt);
  }

  static bool startsMonth(List<TopUpTransaction> items, int index) =>
      index == 0 ||
      !_sameMonth(items[index - 1].createdAt, items[index].createdAt);

  static Money? monthTotal(
    List<TopUpTransaction> items,
    int index, {
    required bool hasMore,
  }) {
    final month = items[index].createdAt;
    var total = Aed.zero;
    for (var i = index; i < items.length; i++) {
      final item = items[i];
      if (!_sameMonth(item.createdAt, month)) return total;
      if (item.status == TopUpTransactionStatus.success) {
        total += item.amount;
      }
    }
    return hasMore ? null : total;
  }

  static DayKind dayKind(DateTime date, DateTime now) {
    if (_sameDay(date, now)) return DayKind.today;
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    if (_sameDay(date, yesterday)) return DayKind.yesterday;
    return DayKind.other;
  }
}
