import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/utils/date_utils.dart';
import '../domain/meal_slot.dart';
import '../../recipes/domain/dish_role.dart';
import '../domain/planned_meal.dart';
import '../domain/planner_repository.dart';

/// Local Drift-backed implementation of [PlannerRepository].
class DriftPlannerRepository implements PlannerRepository {
  DriftPlannerRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<PlannedMeal>> watchMealsInRange(DateTime start, DateTime end) {
    final startStr = AppDateUtils.toStorageDate(start);
    final endStr = AppDateUtils.toStorageDate(end);

    final query = _db.select(_db.plannedMeals)
      ..where((t) => t.date.isBetweenValues(startStr, endStr))
      ..orderBy([(t) => OrderingTerm.asc(t.date)]);

    return query.watch().map((rows) => rows.map(_mapMeal).toList());
  }

  @override
  Stream<List<PlannedMeal>> watchAllMeals() {
    final query = _db.select(_db.plannedMeals)
      ..orderBy([(t) => OrderingTerm.asc(t.date)]);
    return query.watch().map((rows) => rows.map(_mapMeal).toList());
  }

  @override
  Future<List<PlannedMeal>> getMealsInRange(DateTime start, DateTime end) async {
    final startStr = AppDateUtils.toStorageDate(start);
    final endStr = AppDateUtils.toStorageDate(end);

    final query = _db.select(_db.plannedMeals)
      ..where((t) => t.date.isBetweenValues(startStr, endStr))
      ..orderBy([(t) => OrderingTerm.asc(t.date)]);

    final rows = await query.get();
    return rows.map(_mapMeal).toList();
  }

  @override
  Future<List<PlannedMeal>> getAllMeals() async {
    final query = _db.select(_db.plannedMeals)
      ..orderBy([(t) => OrderingTerm.asc(t.date)]);
    final rows = await query.get();
    return rows.map(_mapMeal).toList();
  }

  @override
  Future<void> saveMeal(PlannedMeal meal) async {
    final dateStr = AppDateUtils.toStorageDate(meal.date);

    await _db.into(_db.plannedMeals).insertOnConflictUpdate(
          PlannedMealsCompanion(
            id: Value(meal.id),
            schemaVersion: Value(meal.schemaVersion),
            date: Value(dateStr),
            slot: Value(meal.slot.toJson()),
            recipeId: Value(meal.recipeId),
            customTitle: Value(meal.customTitle),
            locked: Value(meal.locked),
            servings: Value(meal.servings),
            turnedOutWell: Value(meal.turnedOutWell),
            outcomeMarkedAt: Value(meal.outcomeMarkedAt),
            ingredientsDeductedAt: Value(meal.ingredientsDeductedAt),
            role: Value(meal.role.toJson()),
            batchId: Value(meal.batchId),
            isLeftover: Value(meal.isLeftover),
          ),
        );
  }

  @override
  Future<void> deleteMeal(String id) async {
    await (_db.delete(_db.plannedMeals)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> setMealLocked(String id, bool locked) async {
    await (_db.update(_db.plannedMeals)..where((t) => t.id.equals(id)))
        .write(PlannedMealsCompanion(locked: Value(locked)));
  }

  @override
  Future<void> setTurnedOutWell(
    String id,
    bool turnedOutWell,
    DateTime? markedAt,
  ) async {
    await (_db.update(_db.plannedMeals)..where((t) => t.id.equals(id))).write(
      PlannedMealsCompanion(
        turnedOutWell: Value(turnedOutWell),
        outcomeMarkedAt: Value(markedAt),
      ),
    );
  }

  @override
  Future<void> setIngredientsDeductedAt(
    String id,
    DateTime deductedAt,
  ) async {
    await (_db.update(_db.plannedMeals)..where((t) => t.id.equals(id))).write(
      PlannedMealsCompanion(ingredientsDeductedAt: Value(deductedAt)),
    );
  }

  PlannedMeal _mapMeal(PlannedMealRow row) {
    return PlannedMeal(
      id: row.id,
      schemaVersion: row.schemaVersion,
      date: AppDateUtils.fromStorageDate(row.date),
      slot: MealSlot.fromJson(row.slot),
      recipeId: row.recipeId,
      customTitle: row.customTitle,
      locked: row.locked,
      servings: row.servings,
      turnedOutWell: row.turnedOutWell,
      outcomeMarkedAt: row.outcomeMarkedAt,
      ingredientsDeductedAt: row.ingredientsDeductedAt,
      role: DishRole.fromJson(row.role),
      batchId: row.batchId,
      isLeftover: row.isLeftover,
    );
  }
}
