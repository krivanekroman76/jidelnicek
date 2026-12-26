import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../../../core/utils/date_utils.dart';
import '../../family/data/family_providers.dart';
import '../domain/planned_meal.dart';
import '../domain/planner_repository.dart';
import 'drift_planner_repository.dart';
import 'firestore_synced_planner_repository.dart';

/// Immutable inclusive date range key with value equality for providers.
@immutable
class DateRange {
  DateRange(DateTime start, DateTime end)
      : start = AppDateUtils.dateOnly(start),
        end = AppDateUtils.dateOnly(end);

  final DateTime start;
  final DateTime end;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DateRange && other.start == start && other.end == end;
  }

  @override
  int get hashCode => Object.hash(start, end);
}

/// Provides the active [PlannerRepository] implementation.
final plannerRepositoryProvider = Provider<PlannerRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedPlannerRepository(db, family.id);
  }
  return DriftPlannerRepository(db);
});

/// Holds the currently selected week's Monday date in the planner UI.
class SelectedWeekStartNotifier extends Notifier<DateTime> {
  @override
  DateTime build() => AppDateUtils.startOfWeek(DateTime.now());

  void previousWeek() {
    state = state.subtract(const Duration(days: 7));
  }

  void nextWeek() {
    state = state.add(const Duration(days: 7));
  }

  void goToToday() {
    state = AppDateUtils.startOfWeek(DateTime.now());
  }
}

final selectedWeekStartProvider =
    NotifierProvider<SelectedWeekStartNotifier, DateTime>(
  SelectedWeekStartNotifier.new,
);

/// Streams all planned meals within a given [DateRange].
final mealsInRangeProvider =
    StreamProvider.family<List<PlannedMeal>, DateRange>((ref, range) {
  return ref
      .watch(plannerRepositoryProvider)
      .watchMealsInRange(range.start, range.end);
});

/// Streams all planned meals across the whole history.
final allMealsStreamProvider = StreamProvider<List<PlannedMeal>>((ref) {
  return ref.watch(plannerRepositoryProvider).watchAllMeals();
});
