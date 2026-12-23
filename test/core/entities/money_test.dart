import 'package:flutter_test/flutter_test.dart';
import 'package:uae_topup/core/entities/money.dart';
import 'package:uae_topup/core/extensions/money_format.dart';

void main() {
  group('Money', () {
    test('stores AED in fils without floating point drift', () {
      expect(Aed.fromNum(0.1) + Aed.fromNum(0.2), Aed.fromNum(0.3));
      expect(Aed.fromNum(1250.5).fils, 125050);
      expect(Aed.of(3).fils, 300);
    });

    test('compares and does arithmetic', () {
      final ten = Aed.of(10);
      final three = Aed.of(3);
      expect(ten + three, Aed.of(13));
      expect(ten - three, Aed.of(7));
      expect(three * 2, Aed.of(6));
      expect(three < ten, isTrue);
      expect(ten <= ten, isTrue);
      expect(Aed.min(ten, three), three);
      expect(Aed.sum([ten, three, three]), Aed.of(16));
    });

    test('clampToZero never returns a negative amount', () {
      expect(
        (Aed.of(3) - Aed.of(10)).clampToZero(),
        Aed.zero,
      );
      expect(Aed.of(3).clampToZero(), Aed.of(3));
    });

    test('formats with and without fils', () {
      expect(Aed.fromNum(1250.5).format(), 'AED 1,250.50');
      expect(Aed.of(50).format(), 'AED 50.00');
      expect(Aed.of(3000).formatCompact(), 'AED 3,000');
      expect(Aed.fromNum(12.5).formatCompact(), 'AED 12.50');
    });
  });
}
