import 'package:intl/intl.dart';

import '../strings.dart';

/// Utilities for normalizing and formatting calendar dates without time components.
abstract final class AppDateUtils {
  /// Returns a [DateTime] normalized to midnight local time (date-only).
  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Returns a new [DateTime] with [days] added to calendar date.
  static DateTime addDays(DateTime date, int days) =>
      DateTime(date.year, date.month, date.day + days);

  /// Returns the number of calendar days between [a] and [b] using normalized dates.
  static int daysBetween(DateTime a, DateTime b) =>
      dateOnly(b).difference(dateOnly(a)).inDays;

  /// Returns the Monday of the week containing [date], normalized to date-only.
  static DateTime startOfWeek(DateTime date) {
    final normalized = dateOnly(date);
    final diff = normalized.weekday - DateTime.monday;
    return addDays(normalized, -diff);
  }

  /// Returns the 7 days (Monday through Sunday) for the week starting at [weekStart].
  static List<DateTime> weekDays(DateTime weekStart) {
    final monday = startOfWeek(weekStart);
    return List.generate(7, (index) => addDays(monday, index));
  }

  /// Returns the first day of the calendar month containing [date].
  static DateTime startOfMonth(DateTime date) =>
      DateTime(date.year, date.month, 1);

  /// Returns the last day of the calendar month containing [date].
  static DateTime endOfMonth(DateTime date) =>
      DateTime(date.year, date.month + 1, 0);

  /// Formats a date into an ISO-8601 date string (`YYYY-MM-DD`) for storage.
  static String toStorageDate(DateTime date) {
    final normalized = dateOnly(date);
    final y = normalized.year.toString().padLeft(4, '0');
    final m = normalized.month.toString().padLeft(2, '0');
    final d = normalized.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Parses a stored `YYYY-MM-DD` string into a local date-only [DateTime].
  static DateTime fromStorageDate(String value) {
    final parts = value.split('-');
    if (parts.length == 3) {
      final year = int.tryParse(parts[0]);
      final month = int.tryParse(parts[1]);
      final day = int.tryParse(parts[2]);
      if (year != null && month != null && day != null) {
        return DateTime(year, month, day);
      }
    }
    return dateOnly(DateTime.parse(value));
  }

  /// Returns whether two [DateTime] values represent the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Formats a day header in Czech, e.g. `Pondělí 14. 12.`.
  static String formatDayHeader(DateTime date) {
    final weekdayName = AppStrings.weekdayNames[date.weekday - 1];
    return '$weekdayName ${date.day}. ${date.month}.';
  }

  /// Formats a date range concisely, e.g. `14. 12. – 20. 12. 2026`.
  static String formatDateRange(DateTime start, DateTime end) {
    final s = dateOnly(start);
    final e = dateOnly(end);
    if (isSameDay(s, e)) {
      return '${s.day}. ${s.month}. ${s.year}';
    }
    if (s.year == e.year) {
      return '${s.day}. ${s.month}. – ${e.day}. ${e.month}. ${e.year}';
    }
    return '${s.day}. ${s.month}. ${s.year} – ${e.day}. ${e.month}. ${e.year}';
  }

  /// Formats month and year in Czech, e.g. `Prosinec 2026`.
  static String formatMonthYear(DateTime date) {
    try {
      return DateFormat.yMMMM('cs').format(date);
    } catch (_) {
      return '${date.month}. ${date.year}';
    }
  }
}
