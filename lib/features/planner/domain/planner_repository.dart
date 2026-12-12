import 'planned_meal.dart';

/// Contract for persisting and observing planned meals.
abstract interface class PlannerRepository {
  /// Emits planned meals whose date falls within `[start, end]` inclusive.
  Stream<List<PlannedMeal>> watchMealsInRange(DateTime start, DateTime end);

  /// Fetches planned meals whose date falls within `[start, end]` inclusive.
  Future<List<PlannedMeal>> getMealsInRange(DateTime start, DateTime end);

  /// Inserts or updates a planned meal entry.
  Future<void> saveMeal(PlannedMeal meal);

  /// Deletes the planned meal with [id].
  Future<void> deleteMeal(String id);

  /// Updates the lock state of a planned meal.
  Future<void> setMealLocked(String id, bool locked);
}
