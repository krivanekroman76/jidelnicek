import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/planner/domain/planner_day_info.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';

void main() {
  group('computePlannerDayInfo', () {
    final now = DateTime(2026, 12, 31, 14, 30); // Dec 31, 2026 (Thursday)

    test('identifies isToday correctly', () {
      final info = computePlannerDayInfo(
        date: DateTime(2026, 12, 31),
        now: now,
        schedule: const ShopSchedule(),
      );
      expect(info.isToday, isTrue);
      expect(info.isTomorrow, isFalse);
    });

    test('identifies isTomorrow correctly across year boundary (Dec 31 -> Jan 1)', () {
      final info = computePlannerDayInfo(
        date: DateTime(2027, 1, 1),
        now: now,
        schedule: const ShopSchedule(),
      );
      expect(info.isToday, isFalse);
      expect(info.isTomorrow, isTrue);
    });

    test('detects closed shop on closed weekday (e.g. Sunday)', () {
      final sunday = DateTime(2027, 1, 3); // Sunday
      final info = computePlannerDayInfo(
        date: sunday,
        now: now,
        schedule: const ShopSchedule(closedWeekdays: {7}),
      );
      expect(info.shopClosed, isTrue);
      expect(info.closedReason, 'Neděle');
    });

    test('gives priority to specific closed date with name over weekday', () {
      final date = DateTime(2027, 1, 3); // Sunday
      final info = computePlannerDayInfo(
        date: date,
        now: now,
        schedule: ShopSchedule(
          closedWeekdays: const {7},
          closedDates: [
            ShopClosedDate(
              id: '1',
              date: date,
              name: 'Inventura',
            ),
          ],
        ),
      );
      expect(info.shopClosed, isTrue);
      expect(info.closedReason, 'Inventura');
    });
  });
}
