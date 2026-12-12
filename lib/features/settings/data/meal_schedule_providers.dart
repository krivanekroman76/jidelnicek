import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../planner/domain/meal_slot.dart';
import '../domain/meal_schedule_repository.dart';
import 'drift_meal_schedule_repository.dart';

/// Provides the active [MealScheduleRepository] implementation.
final mealScheduleRepositoryProvider = Provider<MealScheduleRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftMealScheduleRepository(db);
});

/// Streams the map of configured meal end times.
final mealScheduleStreamProvider = StreamProvider<Map<MealSlot, TimeOfDay>>((ref) {
  return ref.watch(mealScheduleRepositoryProvider).watchMealTimes();
});
