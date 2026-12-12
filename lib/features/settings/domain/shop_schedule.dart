import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../../../core/utils/date_utils.dart';

@immutable
class ShopOperatingHours {
  const ShopOperatingHours({
    required this.openTime,
    required this.closeTime,
    this.isClosedAllDay = false,
  });

  final TimeOfDay openTime;
  final TimeOfDay closeTime;
  final bool isClosedAllDay;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShopOperatingHours &&
        other.openTime == openTime &&
        other.closeTime == closeTime &&
        other.isClosedAllDay == isClosedAllDay;
  }

  @override
  int get hashCode => Object.hash(openTime, closeTime, isClosedAllDay);
}

/// Representation of a specific calendar date when shops are closed or have special hours.
@immutable
class ShopClosedDate {
  ShopClosedDate({
    required this.id,
    required DateTime date,
    this.name,
    this.hours,
  }) : date = AppDateUtils.dateOnly(date);

  final String id;
  final DateTime date;
  final String? name;
  final ShopOperatingHours? hours;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShopClosedDate &&
        other.id == id &&
        other.date == date &&
        other.name == name &&
        other.hours == hours;
  }

  @override
  int get hashCode => Object.hash(id, date, name, hours);
}

/// Aggregated closure settings containing regular closed weekdays,
/// specific closed dates, and public holidays preset toggle.
@immutable
class ShopSchedule {
  const ShopSchedule({
    this.closedWeekdays = const {7}, // Default Sunday
    this.weekdayHours = const {},
    this.closedDates = const [],
    this.publicHolidaysEnabled = true, // Default true for Czech users
  });

  final Set<int> closedWeekdays;
  final Map<int, ShopOperatingHours> weekdayHours;
  final List<ShopClosedDate> closedDates;
  final bool publicHolidaysEnabled;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShopSchedule &&
        setEquals(other.closedWeekdays, closedWeekdays) &&
        mapEquals(other.weekdayHours, weekdayHours) &&
        listEquals(other.closedDates, closedDates) &&
        other.publicHolidaysEnabled == publicHolidaysEnabled;
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(closedWeekdays),
        Object.hashAll(weekdayHours.entries),
        Object.hashAll(closedDates),
        publicHolidaysEnabled,
      );
}
