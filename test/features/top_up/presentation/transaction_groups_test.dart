import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/features/top_up/domain/entities/top_up_transaction.dart';
import 'package:uae_topup/features/top_up/presentation/utils/transaction_groups.dart';

TopUpTransaction tx(
  DateTime at, {
  int aed = 50,
  TopUpTransactionStatus status = TopUpTransactionStatus.success,
}) => TopUpTransaction(
  id: 'tx_${at.millisecondsSinceEpoch}',
  beneficiaryId: 'ben_1',
  beneficiaryNickname: 'Mom',
  phoneNumber: '+971501234567',
  amount: Aed.of(aed),
  fee: Aed.of(3),
  total: Aed.of(aed + 3),
  status: status,
  createdAt: at,
);

void main() {
  final items = [
    tx(DateTime(2026, 12, 22, 9), aed: 100),
    tx(
      DateTime(2026, 12, 22, 8),
      aed: 20,
      status: TopUpTransactionStatus.failed,
    ),
    tx(DateTime(2026, 12, 20, 18), aed: 50),
    tx(DateTime(2026, 11, 30, 10), aed: 75),
    tx(DateTime(2026, 11, 2, 10), aed: 10),
  ];

  group('day boundaries', () {
    test('a row starts a day when the previous row is another day', () {
      expect(TransactionGroups.startsDay(items, 0), isTrue);
      expect(TransactionGroups.startsDay(items, 1), isFalse);
      expect(TransactionGroups.startsDay(items, 2), isTrue);
    });

    test('a row ends a day when the next row is another day', () {
      expect(TransactionGroups.endsDay(items, 0, hasMore: true), isFalse);
      expect(TransactionGroups.endsDay(items, 1, hasMore: true), isTrue);
    });

    test('the last loaded row stays open while more pages may follow', () {
      expect(TransactionGroups.endsDay(items, 4, hasMore: true), isFalse);
      expect(TransactionGroups.endsDay(items, 4, hasMore: false), isTrue);
    });
  });

  group('month boundaries and totals', () {
    test('a row starts a month when the previous row is another month', () {
      expect(TransactionGroups.startsMonth(items, 0), isTrue);
      expect(TransactionGroups.startsMonth(items, 2), isFalse);
      expect(TransactionGroups.startsMonth(items, 3), isTrue);
    });

    test('a fully loaded month totals its successful top-up amounts', () {
      expect(
        TransactionGroups.monthTotal(items, 0, hasMore: true),
        Aed.of(150),
      );
    });

    test('a month that may continue on the next page has no total yet', () {
      expect(TransactionGroups.monthTotal(items, 3, hasMore: true), isNull);
      expect(
        TransactionGroups.monthTotal(items, 3, hasMore: false),
        Aed.of(85),
      );
    });
  });

  group('day kind', () {
    final now = DateTime(2026, 12, 22, 13);

    test('names today and yesterday', () {
      expect(
        TransactionGroups.dayKind(DateTime(2026, 12, 22, 1), now),
        DayKind.today,
      );
      expect(
        TransactionGroups.dayKind(DateTime(2026, 12, 21, 23), now),
        DayKind.yesterday,
      );
      expect(
        TransactionGroups.dayKind(DateTime(2026, 12, 20), now),
        DayKind.other,
      );
    });

    test('yesterday works across a month boundary', () {
      expect(
        TransactionGroups.dayKind(
          DateTime(2026, 11, 30, 22),
          DateTime(2026, 12, 1, 8),
        ),
        DayKind.yesterday,
      );
    });
  });
}
