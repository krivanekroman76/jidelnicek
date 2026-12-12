import 'package:drift/drift.dart';
import 'package:flutter/material.dart';

import '../../../core/database/app_database.dart';
import '../../planner/domain/meal_slot.dart';
import '../domain/meal_schedule_repository.dart';

/// Local Drift-backed implementation of [MealScheduleRepository].
class DriftMealScheduleRepository implements MealScheduleRepository {
  DriftMealScheduleRepository(this._db);

  final AppDatabase _db;

  static const Map<MealSlot, TimeOfDay> _defaultTimes = {
    MealSlot.breakfast: TimeOfDay(hour: 9, minute: 0),
    MealSlot.morningSnack: TimeOfDay(hour: 10, minute: 30),
    MealSlot.lunch: TimeOfDay(hour: 13, minute: 30),
    MealSlot.afternoonSnack: TimeOfDay(hour: 16, minute: 0),
    MealSlot.dinner: TimeOfDay(hour: 20, minute: 0),
  };

  @override
  Stream<Map<MealSlot, TimeOfDay>> watchMealTimes() {
    return _db.select(_db.mealEndTimes).watch().map(_mapRows);
  }

  @override
  Future<Map<MealSlot, TimeOfDay>> getMealTimes() async {
    final rows = await _db.select(_db.mealEndTimes).get();
    return _mapRows(rows);
  }

  @override
  Future<void> setMealTime(MealSlot slot, TimeOfDay time) async {
    await _db.into(_db.mealEndTimes).insertOnConflictUpdate(
          MealEndTimesCompanion(
            slot: Value(slot.toJson()),
            hour: Value(time.hour),
            minute: Value(time.minute),
          ),
        );
  }

  Map<MealSlot, TimeOfDay> _mapRows(List<MealEndTimeRow> rows) {
    final result = Map<MealSlot, TimeOfDay>.from(_defaultTimes);
    for (final row in rows) {
      final slot = MealSlot.fromJson(row.slot);
      result[slot] = TimeOfDay(hour: row.hour, minute: row.minute);
    }
    return result;
  }
}
