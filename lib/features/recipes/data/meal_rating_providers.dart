import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/database_provider.dart';
import '../domain/meal_rating.dart';
import '../domain/meal_rating_repository.dart';
import 'drift_meal_rating_repository.dart';

final mealRatingRepositoryProvider = Provider<MealRatingRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return DriftMealRatingRepository(db);
});

final allRatingsStreamProvider = StreamProvider<List<MealRating>>((ref) {
  return ref.watch(mealRatingRepositoryProvider).watchAllRatings();
});

final recipeRatingsStreamProvider =
    StreamProvider.family<List<MealRating>, String>((ref, recipeId) {
  return ref.watch(mealRatingRepositoryProvider).watchRatingsForRecipe(recipeId);
});
