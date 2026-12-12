import 'package:flutter/foundation.dart';

import '../../../core/utils/date_utils.dart';
import '../../settings/domain/shop_schedule.dart';
import '../../planner/domain/planner_day_info.dart';

/// Urgency classification for shopping need lines.
enum ShoppingUrgency {
  late,
  today,
  tomorrow,
  thisWeek,
  thisMonth,
  later,
}

/// Result of urgency and suggested date evaluation.
@immutable
class UrgencyResult {
  const UrgencyResult({
    required this.urgency,
    required this.isLate,
    this.suggestedDate,
  });

  final ShoppingUrgency urgency;
  final bool isLate;
  final DateTime? suggestedDate;
}

/// Classifies shopping urgency relative to [now] and [shopSchedule].
UrgencyResult classifyShoppingUrgency({
  required DateTime? buyByDate,
  required DateTime now,
  required ShopSchedule shopSchedule,
}) {
  final today = AppDateUtils.dateOnly(now);
  final tomorrow = today.add(const Duration(days: 1));

  // If buyByDate is null or earlier than today, it's late.
  if (buyByDate == null || buyByDate.isBefore(today)) {
    // Find next open shop day on or after today
    DateTime? suggested;
    var check = today;
    for (var i = 0; i < 30; i++) {
      final info = computePlannerDayInfo(
        date: check,
        now: now,
        schedule: shopSchedule,
      );
      if (!info.shopClosed) {
        suggested = check;
        break;
      }
      check = check.add(const Duration(days: 1));
    }

    return UrgencyResult(
      urgency: ShoppingUrgency.late,
      isLate: true,
      suggestedDate: suggested,
    );
  }

  final normalizedBuyBy = AppDateUtils.dateOnly(buyByDate);

  if (AppDateUtils.isSameDay(normalizedBuyBy, today)) {
    return const UrgencyResult(
      urgency: ShoppingUrgency.today,
      isLate: false,
    );
  }

  if (AppDateUtils.isSameDay(normalizedBuyBy, tomorrow)) {
    return const UrgencyResult(
      urgency: ShoppingUrgency.tomorrow,
      isLate: false,
    );
  }

  // Check if within current week (Monday through Sunday) after tomorrow
  final weekStart = AppDateUtils.startOfWeek(today);
  final weekEnd = weekStart.add(const Duration(days: 6));

  if (!normalizedBuyBy.isBefore(weekStart) && !normalizedBuyBy.isAfter(weekEnd)) {
    return UrgencyResult(
      urgency: ShoppingUrgency.thisWeek,
      isLate: false,
      suggestedDate: normalizedBuyBy,
    );
  }

  // Check if within current calendar month after that
  final monthStart = AppDateUtils.startOfMonth(today);
  final monthEnd = AppDateUtils.endOfMonth(today);

  if (!normalizedBuyBy.isBefore(monthStart) && !normalizedBuyBy.isAfter(monthEnd)) {
    return UrgencyResult(
      urgency: ShoppingUrgency.thisMonth,
      isLate: false,
      suggestedDate: normalizedBuyBy,
    );
  }

  return UrgencyResult(
    urgency: ShoppingUrgency.later,
    isLate: false,
    suggestedDate: normalizedBuyBy,
  );
}
