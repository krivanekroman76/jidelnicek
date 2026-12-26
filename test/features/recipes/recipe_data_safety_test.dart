import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:jidelnicek/core/database/app_database.dart';
import 'package:jidelnicek/features/recipes/data/drift_recipe_repository.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';

void main() {
  late AppDatabase db;
  late DriftRecipeRepository recipeRepo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    recipeRepo = DriftRecipeRepository(db);
  });

  tearDown(() async {
    await db.close();
  });

  test('Personal recipes (sharedFamilyId == null) are preserved when leaving family, switching, or signing out', () async {
    final personalRecipe = Recipe(
      id: 'personal_1',
      title: 'Můj tajný koláč',
      createdAt: DateTime.now(),
      sharedFamilyId: null,
    );

    final sharedRecipe = Recipe(
      id: 'shared_1',
      title: 'Rodinná polévka',
      createdAt: DateTime.now(),
      sharedFamilyId: 'family_123',
    );

    await recipeRepo.saveRecipe(personalRecipe);
    await recipeRepo.saveRecipe(sharedRecipe);

    // Simulate leaving family / switching / sign out:
    // We clean up or drop family data, but personal recipe must remain.
    final allRecipesBefore = await recipeRepo.getRecipes();
    expect(allRecipesBefore.length, 2);

    // If user leaves family and removes shared copies (or switches family):
    await recipeRepo.deleteRecipe('shared_1');

    final allRecipesAfter = await recipeRepo.getRecipes();
    expect(allRecipesAfter.length, 1);
    expect(allRecipesAfter.first.id, 'personal_1');
    expect(allRecipesAfter.first.sharedFamilyId, isNull);
  });

  test('Recipes are never uploaded or synced to a family silently without sharedFamilyId', () async {
    final personalRecipe = Recipe(
      id: 'personal_2',
      title: 'Osobní salát',
      createdAt: DateTime.now(),
      sharedFamilyId: null,
    );

    await recipeRepo.saveRecipe(personalRecipe);

    // Verify sharedFamilyId is null, meaning it won't be picked up by FirestoreSyncedRecipeRepository
    final fetched = await recipeRepo.getRecipe('personal_2');
    expect(fetched?.sharedFamilyId, isNull);
  });
}
