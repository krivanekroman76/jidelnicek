import 'dart:convert';

import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../planner/domain/meal_slot.dart';
import '../domain/dish_role.dart';
import '../domain/ingredient.dart';
import '../domain/prep_type.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';
import '../domain/recipe_step.dart';

/// Local Drift-backed implementation of [RecipeRepository].
class DriftRecipeRepository implements RecipeRepository {
  DriftRecipeRepository(this._db);

  final AppDatabase _db;

  @override
  Stream<List<Recipe>> watchRecipes() {
    final query = _db.select(_db.recipes)
      ..orderBy([(t) => OrderingTerm.asc(t.title)]);
    return query.watch().asyncMap(_hydrateRecipes);
  }

  @override
  Future<List<Recipe>> getRecipes() async {
    final query = _db.select(_db.recipes)
      ..orderBy([(t) => OrderingTerm.asc(t.title)]);
    final rows = await query.get();
    return _hydrateRecipes(rows);
  }

  @override
  Stream<Recipe?> watchRecipe(String id) {
    final query = _db.select(_db.recipes)..where((t) => t.id.equals(id));
    return query.watchSingleOrNull().asyncMap((row) async {
      if (row == null) return null;
      return _hydrateRecipe(row);
    });
  }

  @override
  Future<Recipe?> getRecipe(String id) async {
    final query = _db.select(_db.recipes)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _hydrateRecipe(row);
  }

  @override
  Future<void> saveRecipe(Recipe recipe) {
    return _db.transaction(() async {
      await _db.into(_db.recipes).insertOnConflictUpdate(
            RecipesCompanion(
              id: Value(recipe.id),
              schemaVersion: Value(recipe.schemaVersion),
              title: Value(recipe.title),
              description: Value(recipe.description),
              servings: Value(recipe.servings),
              prepMinutes: Value(recipe.prepMinutes),
              cookMinutes: Value(recipe.cookMinutes),
              coursesJson: Value(
                jsonEncode(recipe.courses.map((c) => c.toJson()).toList()),
              ),
              tagsJson: Value(jsonEncode(recipe.tags)),
              photoPath: Value(recipe.photoPath),
              source: Value(recipe.source),
              cooked: Value(recipe.cooked),
              createdAt: Value(recipe.createdAt),
              role: Value(recipe.role.toJson()),
              standalone: Value(recipe.standalone),
              prepType: Value(recipe.prepType.toJson()),
              shelfLifeDays: Value(recipe.shelfLifeDays),
              mealsPerBatch: Value(recipe.mealsPerBatch),
              sharedFamilyId: Value(recipe.sharedFamilyId),
            ),
          );

      await (_db.delete(_db.ingredients)
            ..where((t) => t.recipeId.equals(recipe.id)))
          .go();

      for (var i = 0; i < recipe.ingredients.length; i++) {
        final ingredient = recipe.ingredients[i];
        await _db.into(_db.ingredients).insert(
              IngredientsCompanion.insert(
                recipeId: recipe.id,
                sortOrder: i,
                groupName: Value(ingredient.group),
                name: ingredient.name,
                amount: ingredient.amount,
                unit: ingredient.unit.toJson(),
                note: Value(ingredient.note),
                needsFresh: Value(ingredient.needsFresh),
              ),
            );
      }

      await (_db.delete(_db.recipeSteps)
            ..where((t) => t.recipeId.equals(recipe.id)))
          .go();

      for (var i = 0; i < recipe.steps.length; i++) {
        final step = recipe.steps[i];
        await _db.into(_db.recipeSteps).insert(
              RecipeStepsCompanion.insert(
                recipeId: recipe.id,
                stepOrder: i,
                stepText: step.text,
                timerMinutes: Value(step.timerMinutes),
              ),
            );
      }
    });
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await (_db.delete(_db.recipes)..where((t) => t.id.equals(id))).go();
  }

  @override
  Future<void> setCooked(String id, bool cooked) async {
    await (_db.update(_db.recipes)..where((t) => t.id.equals(id)))
        .write(RecipesCompanion(cooked: Value(cooked)));
  }

  Future<List<Recipe>> _hydrateRecipes(List<RecipeRow> rows) async {
    if (rows.isEmpty) return const [];

    final ids = rows.map((r) => r.id).toList();

    final ingredientRows = await (_db.select(_db.ingredients)
          ..where((t) => t.recipeId.isIn(ids))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();

    final stepRows = await (_db.select(_db.recipeSteps)
          ..where((t) => t.recipeId.isIn(ids))
          ..orderBy([(t) => OrderingTerm.asc(t.stepOrder)]))
        .get();

    final ingredientsByRecipe = <String, List<Ingredient>>{};
    for (final row in ingredientRows) {
      ingredientsByRecipe
          .putIfAbsent(row.recipeId, () => [])
          .add(_mapIngredient(row));
    }

    final stepsByRecipe = <String, List<RecipeStep>>{};
    for (final row in stepRows) {
      stepsByRecipe.putIfAbsent(row.recipeId, () => []).add(_mapStep(row));
    }

    return rows
        .map(
          (row) => _mapRecipe(
            row,
            ingredients: ingredientsByRecipe[row.id] ?? const [],
            steps: stepsByRecipe[row.id] ?? const [],
          ),
        )
        .toList();
  }

  Future<Recipe> _hydrateRecipe(RecipeRow row) async {
    final ingredientRows = await (_db.select(_db.ingredients)
          ..where((t) => t.recipeId.equals(row.id))
          ..orderBy([(t) => OrderingTerm.asc(t.sortOrder)]))
        .get();

    final stepRows = await (_db.select(_db.recipeSteps)
          ..where((t) => t.recipeId.equals(row.id))
          ..orderBy([(t) => OrderingTerm.asc(t.stepOrder)]))
        .get();

    return _mapRecipe(
      row,
      ingredients: ingredientRows.map(_mapIngredient).toList(),
      steps: stepRows.map(_mapStep).toList(),
    );
  }

  Recipe _mapRecipe(
    RecipeRow row, {
    required List<Ingredient> ingredients,
    required List<RecipeStep> steps,
  }) {
    final decodedCourses =
        (jsonDecode(row.coursesJson) as List<dynamic>? ?? const [])
            .map((e) => MealSlot.fromJson(e as String))
            .toSet();
    final decodedTags = (jsonDecode(row.tagsJson) as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList();

    return Recipe(
      id: row.id,
      schemaVersion: row.schemaVersion,
      title: row.title,
      description: row.description,
      servings: row.servings,
      prepMinutes: row.prepMinutes,
      cookMinutes: row.cookMinutes,
      courses: decodedCourses,
      tags: decodedTags,
      ingredients: ingredients,
      steps: steps,
      photoPath: row.photoPath,
      source: row.source,
      cooked: row.cooked,
      createdAt: row.createdAt,
      role: DishRole.fromJson(row.role),
      standalone: row.standalone,
      prepType: PrepType.fromJson(row.prepType),
      shelfLifeDays: row.shelfLifeDays,
      mealsPerBatch: row.mealsPerBatch,
      sharedFamilyId: row.sharedFamilyId,
    );
  }

  Ingredient _mapIngredient(IngredientRow row) {
    return Ingredient(
      group: row.groupName,
      name: row.name,
      amount: row.amount,
      unit: IngredientUnit.fromJson(row.unit),
      note: row.note,
      needsFresh: row.needsFresh,
    );
  }

  RecipeStep _mapStep(RecipeStepRow row) {
    return RecipeStep(
      text: row.stepText,
      timerMinutes: row.timerMinutes,
    );
  }
}
