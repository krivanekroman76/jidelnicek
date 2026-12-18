import 'meal_rating.dart';

/// Contract for persisting and observing local meal ratings.
abstract interface class MealRatingRepository {
  Stream<List<MealRating>> watchRatingsForRecipe(String recipeId);
  Stream<List<MealRating>> watchAllRatings();
  Future<List<MealRating>> getRatingsForRecipe(String recipeId);
  Future<List<MealRating>> getAllRatings();
  Future<MealRating?> getRatingForMeal(String plannedMealId, {String? raterId});
  Future<void> saveRating(MealRating rating);
  Future<void> deleteRating(String id);
}
