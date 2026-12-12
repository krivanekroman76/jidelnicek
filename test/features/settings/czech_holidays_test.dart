import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/settings/domain/czech_holidays.dart';

void main() {
  group('computeEasterSunday', () {
    test('computes Easter Sunday correctly for known years', () {
      expect(computeEasterSunday(2024), DateTime(2024, 3, 31));
      expect(computeEasterSunday(2025), DateTime(2025, 4, 20));
      expect(computeEasterSunday(2026), DateTime(2026, 4, 5));
      expect(computeEasterSunday(2027), DateTime(2027, 3, 28));
    });
  });

  group('getCzechPublicHolidaysForYear', () {
    test('returns 13 public holidays per year', () {
      final holidays2026 = getCzechPublicHolidaysForYear(2026);
      expect(holidays2026.length, 13);
    });

    test('includes Good Friday and Easter Monday on correct dates for 2026', () {
      final holidays = getCzechPublicHolidaysForYear(2026);

      final goodFriday = holidays.firstWhere(
        (h) => h.id == 'cz_holiday_2026_good_friday',
      );
      expect(goodFriday.date, DateTime(2026, 4, 3));
      expect(goodFriday.name, 'Velký pátek');

      final easterMonday = holidays.firstWhere(
        (h) => h.id == 'cz_holiday_2026_easter_monday',
      );
      expect(easterMonday.date, DateTime(2026, 4, 6));
      expect(easterMonday.name, 'Velikonoční pondělí');
    });

    test('includes fixed holidays', () {
      final holidays = getCzechPublicHolidaysForYear(2026);
      expect(
        holidays.any((h) => h.date.month == 1 && h.date.day == 1),
        isTrue,
      );
      expect(
        holidays.any((h) => h.date.month == 5 && h.date.day == 1),
        isTrue,
      );
      expect(
        holidays.any((h) => h.date.month == 12 && h.date.day == 24),
        isTrue,
      );
    });
  });
}
