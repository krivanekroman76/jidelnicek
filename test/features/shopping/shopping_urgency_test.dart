import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/shopping_urgency.dart';

void main() {
  group('classifyShoppingUrgency', () {
    final now = DateTime(2026, 6, 15); // Monday

    test('classifies late when buyByDate is in the past', () {
      final result = classifyShoppingUrgency(
        buyByDate: DateTime(2026, 6, 14),
        now: now,
        shopSchedule: const ShopSchedule(),
      );
      expect(result.urgency, ShoppingUrgency.late);
      expect(result.isLate, isTrue);
    });

    test('classifies today when buyByDate is today', () {
      final result = classifyShoppingUrgency(
        buyByDate: DateTime(2026, 6, 15),
        now: now,
        shopSchedule: const ShopSchedule(),
      );
      expect(result.urgency, ShoppingUrgency.today);
      expect(result.isLate, isFalse);
    });

    test('classifies tomorrow when buyByDate is tomorrow', () {
      final result = classifyShoppingUrgency(
        buyByDate: DateTime(2026, 6, 16),
        now: now,
        shopSchedule: const ShopSchedule(),
      );
      expect(result.urgency, ShoppingUrgency.tomorrow);
      expect(result.isLate, isFalse);
    });

    test('classifies thisWeek when buyByDate is later in the current week', () {
      final result = classifyShoppingUrgency(
        buyByDate: DateTime(2026, 6, 18), // Thursday
        now: now,
        shopSchedule: const ShopSchedule(),
      );
      expect(result.urgency, ShoppingUrgency.thisWeek);
      expect(result.isLate, isFalse);
    });
  });
}
