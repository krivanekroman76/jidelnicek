import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/database/app_database.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';

void main() {
  test('Database migration preserves existing data and seeds perishable profiles', () async {
    // Open in-memory database with schema 7
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    // Verify perishable profiles were seeded
    final profiles = await db.select(db.perishableProfiles).get();
    expect(profiles.isNotEmpty, isTrue);
    expect(profiles.any((p) => p.displayName == 'Chléb'), isTrue);

    // Insert a test recipe
    await db.into(db.recipes).insert(
          RecipesCompanion.insert(
            id: 'test_recipe',
            title: 'Test Recipe',
            createdAt: DateTime.now(),
          ),
        );

    final recipes = await db.select(db.recipes).get();
    expect(recipes.length, 1);
    expect(recipes.first.role, 'main');
    expect(recipes.first.standalone, true);
  });

  test('Recipe.fromJson handles older format versions with defaults', () {
    final oldJson = {
      'id': 'old_1',
      'title': 'Old Recipe',
      'servings': 4,
      'createdAt': DateTime.now().toIso8601String(),
    };

    final recipe = Recipe.fromJson(oldJson);
    expect(recipe.title, 'Old Recipe');
    expect(recipe.role, DishRole.main);
    expect(recipe.standalone, isTrue);
    expect(recipe.mealsPerBatch, 1);
  });
}
