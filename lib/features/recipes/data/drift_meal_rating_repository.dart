import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/meal_rating.dart';
import '../domain/meal_rating_repository.dart';

/// Local Drift-backed implementation of [MealRatingRepository].
class DriftMealRatingRepository implements MealRatingRepository {
  DriftMealRatingRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<MealRating>> watchRatingsForRecipe(String recipeId) {
    final query = _db.select(_db.mealRatings)
      ..where((t) => t.recipeId.equals(recipeId))
      ..orderBy([(t) => OrderingTerm.desc(t.ratedAt)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Stream<List<MealRating>> watchAllRatings() {
    final query = _db.select(_db.mealRatings)
      ..orderBy([(t) => OrderingTerm.desc(t.ratedAt)]);
    return query.watch().map((rows) => rows.map(_mapRow).toList());
  }

  @override
  Future<List<MealRating>> getRatingsForRecipe(String recipeId) async {
    final query = _db.select(_db.mealRatings)
      ..where((t) => t.recipeId.equals(recipeId))
      ..orderBy([(t) => OrderingTerm.desc(t.ratedAt)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<List<MealRating>> getAllRatings() async {
    final query = _db.select(_db.mealRatings)
      ..orderBy([(t) => OrderingTerm.desc(t.ratedAt)]);
    final rows = await query.get();
    return rows.map(_mapRow).toList();
  }

  @override
  Future<MealRating?> getRatingForMeal(
    String plannedMealId, {
    String? raterId,
  }) async {
    final query = _db.select(_db.mealRatings)
      ..where(
        (t) =>
            t.plannedMealId.equals(plannedMealId) &
            (raterId == null ? t.raterId.isNull() : t.raterId.equals(raterId)),
      );
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _mapRow(row);
  }

  @override
  Future<void> saveRating(MealRating rating) async {
    await _db.transaction(() async {
      final existing = await getRatingForMeal(
        rating.plannedMealId,
        raterId: rating.raterId,
      );

      final ratingToSave = existing != null
          ? rating.copyWith(id: existing.id)
          : rating;

      await _db.into(_db.mealRatings).insertOnConflictUpdate(
            MealRatingsCompanion(
              id: Value(ratingToSave.id),
              plannedMealId: Value(ratingToSave.plannedMealId),
              recipeId: Value(ratingToSave.recipeId),
              raterId: Value(ratingToSave.raterId),
              stars: Value(ratingToSave.stars),
              note: Value(ratingToSave.note),
              ratedAt: Value(ratingToSave.ratedAt),
            ),
          );
    });
  }

  @override
  Future<void> deleteRating(String id) async {
    await (_db.delete(_db.mealRatings)..where((t) => t.id.equals(id))).go();
  }

  MealRating _mapRow(MealRatingRow row) {
    return MealRating(
      id: row.id,
      plannedMealId: row.plannedMealId,
      recipeId: row.recipeId,
      raterId: row.raterId,
      stars: row.stars,
      note: row.note,
      ratedAt: row.ratedAt,
    );
  }
}
