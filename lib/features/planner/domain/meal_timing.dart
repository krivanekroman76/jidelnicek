import 'package:flutter/material.dart';

import '../../../core/utils/date_utils.dart';
import '../domain/meal_slot.dart';

/// Pure function that determines whether a meal slot on [date] has passed relative to [now],
/// based on the configured [mealTimes] end times.
bool isMealPast({
  required DateTime date,
  required MealSlot slot,
  required DateTime now,
  required Map<MealSlot, TimeOfDay> mealTimes,
}) {
  final targetDate = AppDateUtils.dateOnly(date);
  final currentDate = AppDateUtils.dateOnly(now);

  if (targetDate.isBefore(currentDate)) return true;
  if (targetDate.isAfter(currentDate)) return false;

  // Same day: check end time
  final defaultTime = switch (slot) {
    MealSlot.breakfast => const TimeOfDay(hour: 9, minute: 0),
    MealSlot.morningSnack => const TimeOfDay(hour: 10, minute: 30),
    MealSlot.lunch => const TimeOfDay(hour: 13, minute: 30),
    MealSlot.afternoonSnack => const TimeOfDay(hour: 16, minute: 0),
    MealSlot.dinner => const TimeOfDay(hour: 20, minute: 0),
  };

  final endTime = mealTimes[slot] ?? defaultTime;
  final slotEndDateTime = DateTime(
    targetDate.year,
    targetDate.month,
    targetDate.day,
    endTime.hour,
    endTime.minute,
  );

  return now.isAfter(slotEndDateTime);
}
