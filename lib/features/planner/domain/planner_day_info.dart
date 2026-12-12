import 'package:flutter/foundation.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../settings/domain/czech_holidays.dart';
import '../../settings/domain/shop_schedule.dart';

/// Computed status for a calendar day in the planner.
@immutable
class PlannerDayInfo {
  const PlannerDayInfo({
    required this.date,
    required this.isToday,
    required this.isTomorrow,
    required this.shopClosed,
    this.closedReason,
  });

  final DateTime date;
  final bool isToday;
  final bool isTomorrow;
  final bool shopClosed;
  final String? closedReason;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlannerDayInfo &&
        other.date == date &&
        other.isToday == isToday &&
        other.isTomorrow == isTomorrow &&
        other.shopClosed == shopClosed &&
        other.closedReason == closedReason;
  }

  @override
  int get hashCode =>
      Object.hash(date, isToday, isTomorrow, shopClosed, closedReason);
}

/// Evaluates today, tomorrow, and shop closure status for a [date] relative to [now].
PlannerDayInfo computePlannerDayInfo({
  required DateTime date,
  required DateTime now,
  required ShopSchedule schedule,
}) {
  final target = AppDateUtils.dateOnly(date);
  final today = AppDateUtils.dateOnly(now);
  final tomorrow = today.add(const Duration(days: 1));

  final isToday = AppDateUtils.isSameDay(target, today);
  final isTomorrow = AppDateUtils.isSameDay(target, tomorrow);

  // 1. Check specific closed dates
  ShopClosedDate? matchedSpecific;
  for (final closedDate in schedule.closedDates) {
    if (AppDateUtils.isSameDay(closedDate.date, target)) {
      matchedSpecific = closedDate;
      break;
    }
  }

  // 2. Check public holidays if enabled
  ShopClosedDate? matchedHoliday;
  if (schedule.publicHolidaysEnabled) {
    final holidays = getCzechPublicHolidaysForYear(target.year);
    for (final h in holidays) {
      if (AppDateUtils.isSameDay(h.date, target)) {
        matchedHoliday = h;
        break;
      }
    }
  }

  final isClosedBySpecific = matchedSpecific != null &&
      (matchedSpecific.hours?.isClosedAllDay ?? true);
  final isClosedByHoliday = matchedHoliday != null;
  final isClosedByWeekday = schedule.closedWeekdays.contains(target.weekday);

  final shopClosed = isClosedBySpecific || isClosedByHoliday || isClosedByWeekday;

  String? closedReason;
  if (isClosedBySpecific) {
    closedReason =
        (matchedSpecific.name != null && matchedSpecific.name!.trim().isNotEmpty)
            ? matchedSpecific.name!.trim()
            : AppStrings.shopClosed;
  } else if (isClosedByHoliday) {
    closedReason = matchedHoliday.name ?? AppStrings.shopClosed;
  } else if (isClosedByWeekday) {
    closedReason = AppStrings.weekdayNames[target.weekday - 1];
  }

  return PlannerDayInfo(
    date: target,
    isToday: isToday,
    isTomorrow: isTomorrow,
    shopClosed: shopClosed,
    closedReason: closedReason,
  );
}
