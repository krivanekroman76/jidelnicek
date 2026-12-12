import 'recipe.dart';

/// Contract for persisting and observing recipes.
///
/// Implementations can be backed by local Drift storage or remote Firestore.
abstract interface class RecipeRepository {
  /// Emits the full list of recipes whenever changes occur.
  Stream<List<Recipe>> watchRecipes();

  /// Returns all stored recipes.
  Future<List<Recipe>> getRecipes();

  /// Emits updates for a single recipe, or `null` if it does not exist.
  Stream<Recipe?> watchRecipe(String id);

  /// Fetches a single recipe by [id], or `null` if not found.
  Future<Recipe?> getRecipe(String id);

  /// Inserts or updates [recipe] along with its ingredients and steps.
  Future<void> saveRecipe(Recipe recipe);

  /// Deletes the recipe with [id].
  Future<void> deleteRecipe(String id);

  /// Updates the [cooked] ("turned out well") flag of a recipe.
  Future<void> setCooked(String id, bool cooked);
}
