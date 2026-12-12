import 'package:flutter/material.dart';
import '../../planner/domain/meal_slot.dart';

/// Contract for persisting and observing meal end times configuration.
abstract interface class MealScheduleRepository {
  /// Emits the map of meal end times.
  Stream<Map<MealSlot, TimeOfDay>> watchMealTimes();

  /// Gets a snapshot of meal end times.
  Future<Map<MealSlot, TimeOfDay>> getMealTimes();

  /// Sets the end time for a specific [slot].
  Future<void> setMealTime(MealSlot slot, TimeOfDay time);
}
