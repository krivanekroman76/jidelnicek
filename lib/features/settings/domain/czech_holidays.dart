import 'shop_schedule.dart';

/// Calculates Easter Sunday for a given Gregorian calendar [year].
DateTime computeEasterSunday(int year) {
  final a = year % 19;
  final b = year ~/ 100;
  final c = year % 100;
  final d = b ~/ 4;
  final e = b % 4;
  final f = (b + 8) ~/ 25;
  final g = (b - f + 1) ~/ 3;
  final h = (19 * a + b - d - g + 15) % 30;
  final i = c ~/ 4;
  final k = c % 4;
  final l = (32 + 2 * e + 2 * i - h - k) % 7;
  final m = (a + 11 * h + 22 * l) ~/ 451;
  final month = (h + l - 7 * m + 114) ~/ 31;
  final day = ((h + l - 7 * m + 114) % 31) + 1;
  return DateTime(year, month, day);
}

/// Computes the 13 official Czech public holidays for a given [year],
/// including Easter-based Good Friday and Easter Monday.
List<ShopClosedDate> getCzechPublicHolidaysForYear(int year) {
  final easterSunday = computeEasterSunday(year);
  final goodFriday = easterSunday.subtract(const Duration(days: 2));
  final easterMonday = easterSunday.add(const Duration(days: 1));

  return [
    ShopClosedDate(
      id: 'cz_holiday_${year}_01_01',
      date: DateTime(year, 1, 1),
      name: 'Den obnovy samostatného českého státu; Nový rok',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_good_friday',
      date: goodFriday,
      name: 'Velký pátek',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_easter_monday',
      date: easterMonday,
      name: 'Velikonoční pondělí',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_05_01',
      date: DateTime(year, 5, 1),
      name: 'Svátek práce',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_05_08',
      date: DateTime(year, 5, 8),
      name: 'Den vítězství',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_07_05',
      date: DateTime(year, 7, 5),
      name: 'Den slovanských věrozvěstů Cyrila a Metoděje',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_07_06',
      date: DateTime(year, 7, 6),
      name: 'Den upálení mistra Jana Husa',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_09_28',
      date: DateTime(year, 9, 28),
      name: 'Den české státnosti',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_10_28',
      date: DateTime(year, 10, 28),
      name: 'Den vzniku samostatného československého státu',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_11_17',
      date: DateTime(year, 11, 17),
      name: 'Den boje za svobodu a demokracii',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_12_24',
      date: DateTime(year, 12, 24),
      name: 'Štědrý den',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_12_25',
      date: DateTime(year, 12, 25),
      name: '1. svátek vánoční',
    ),
    ShopClosedDate(
      id: 'cz_holiday_${year}_12_26',
      date: DateTime(year, 12, 26),
      name: '2. svátek vánoční',
    ),
  ];
}
