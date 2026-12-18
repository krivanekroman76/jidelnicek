import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../planner/data/planner_providers.dart';
import '../domain/recipe_stats.dart';
import 'meal_rating_providers.dart';

/// Provides computed [RecipeStats] for a given [recipeId].
final recipeStatsProvider =
    Provider.family<RecipeStats, String>((ref, recipeId) {
  final mealsAsync = ref.watch(allMealsStreamProvider);
  final ratingsAsync = ref.watch(recipeRatingsStreamProvider(recipeId));

  final meals = mealsAsync.value ?? const [];
  final ratings = ratingsAsync.value ?? const [];

  return computeRecipeStats(
    recipeId: recipeId,
    meals: meals,
    ratings: ratings,
  );
});
