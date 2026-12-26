import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../../family/data/family_providers.dart';
import '../../../core/firebase/firebase_providers.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';
import 'drift_recipe_repository.dart';
import 'firestore_synced_recipe_repository.dart';

/// Provides the active [RecipeRepository] implementation (local Drift or Firestore Family-synced).
final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final isAvailable = ref.watch(firebaseAvailableProvider);
  final family = ref.watch(myFamilyStreamProvider).asData?.value;

  if (isAvailable && family != null) {
    return FirestoreSyncedRecipeRepository(db, family.id);
  }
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
