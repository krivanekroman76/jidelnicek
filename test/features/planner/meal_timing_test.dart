import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/meal_timing.dart';

void main() {
  group('isMealPast', () {
    final now = DateTime(2026, 6, 15, 12, 0); // June 15, 2026, 12:00 PM
    final defaultTimes = <MealSlot, TimeOfDay>{
      MealSlot.breakfast: const TimeOfDay(hour: 9, minute: 0),
      MealSlot.lunch: const TimeOfDay(hour: 13, minute: 30),
      MealSlot.dinner: const TimeOfDay(hour: 20, minute: 0),
    };

    test('any earlier date is past', () {
      expect(
        isMealPast(
          date: DateTime(2026, 6, 14, 23, 59),
          slot: MealSlot.dinner,
          now: now,
          mealTimes: defaultTimes,
        ),
        isTrue,
      );
    });

    test('any later date is not past', () {
      expect(
        isMealPast(
          date: DateTime(2026, 6, 16, 0, 1),
          slot: MealSlot.breakfast,
          now: now,
          mealTimes: defaultTimes,
        ),
        isFalse,
      );
    });

    test('same day before end time is not past', () {
      expect(
        isMealPast(
          date: DateTime(2026, 6, 15),
          slot: MealSlot.lunch, // 13:30, now is 12:00
          now: now,
          mealTimes: defaultTimes,
        ),
        isFalse,
      );
    });

    test('same day after end time is past', () {
      expect(
        isMealPast(
          date: DateTime(2026, 6, 15),
          slot: MealSlot.breakfast, // 09:00, now is 12:00
          now: now,
          mealTimes: defaultTimes,
        ),
        isTrue,
      );
    });
  });
}
