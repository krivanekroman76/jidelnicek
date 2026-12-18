import 'planned_meal.dart';

/// Contract for persisting and observing planned meals.
abstract interface class PlannerRepository {
  /// Emits planned meals whose date falls within `[start, end]` inclusive.
  Stream<List<PlannedMeal>> watchMealsInRange(DateTime start, DateTime end);

  /// Emits all planned meals.
  Stream<List<PlannedMeal>> watchAllMeals();

  /// Fetches planned meals whose date falls within `[start, end]` inclusive.
  Future<List<PlannedMeal>> getMealsInRange(DateTime start, DateTime end);

  /// Fetches all planned meals.
  Future<List<PlannedMeal>> getAllMeals();

  /// Inserts or updates a planned meal entry.
  Future<void> saveMeal(PlannedMeal meal);

  /// Deletes the planned meal with [id].
  Future<void> deleteMeal(String id);

  /// Updates the lock state of a planned meal.
  Future<void> setMealLocked(String id, bool locked);

  /// Updates the "turned out well" outcome state of a planned meal.
  Future<void> setTurnedOutWell(String id, bool turnedOutWell, DateTime? markedAt);

  /// Updates the timestamp when ingredients were deducted for a planned meal.
  Future<void> setIngredientsDeductedAt(String id, DateTime deductedAt);
}
