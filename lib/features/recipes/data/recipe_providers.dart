import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';
import 'drift_recipe_repository.dart';

/// Provides the active [RecipeRepository] implementation.
///
/// Swap this provider's implementation when cloud sync (Firestore) is added.
final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftRecipeRepository(db);
});

/// Streams all saved recipes sorted alphabetically by title.
final recipesListProvider = StreamProvider<List<Recipe>>((ref) {
  return ref.watch(recipeRepositoryProvider).watchRecipes();
});

/// Streams a single recipe by its ID.
final recipeDetailProvider = StreamProvider.family<Recipe?, String>((ref, id) {
  return ref.watch(recipeRepositoryProvider).watchRecipe(id);
});
