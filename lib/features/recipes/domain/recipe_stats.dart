import 'package:flutter/foundation.dart';

import '../../planner/domain/planned_meal.dart';
import 'meal_rating.dart';

/// Aggregated statistics for a recipe computed from meal history and ratings.
@immutable
class RecipeStats {
  const RecipeStats({
    required this.recipeId,
    required this.timesCooked,
    this.lastCookedAt,
    required this.ratingCount,
    required this.averageStars,
  });

  final String recipeId;
  final int timesCooked;
  final DateTime? lastCookedAt;
  final int ratingCount;
  final double averageStars;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RecipeStats &&
        other.recipeId == recipeId &&
        other.timesCooked == timesCooked &&
        other.lastCookedAt == lastCookedAt &&
        other.ratingCount == ratingCount &&
        other.averageStars == averageStars;
  }

  @override
  int get hashCode => Object.hash(
        recipeId,
        timesCooked,
        lastCookedAt,
        ratingCount,
        averageStars,
      );
}

/// Pure function computing [RecipeStats] for [recipeId] from [meals] and [ratings].
RecipeStats computeRecipeStats({
  required String recipeId,
  required List<PlannedMeal> meals,
  required List<MealRating> ratings,
}) {
  final recipeMeals = meals.where((m) => m.recipeId == recipeId && !m.isLeftover).toList();
  final recipeRatings = ratings.where((r) => r.recipeId == recipeId).toList();

  final ratedMealIds = recipeRatings.map((r) => r.plannedMealId).toSet();
  final cookedMeals = recipeMeals.where(
    (m) => m.turnedOutWell || m.outcomeMarkedAt != null || ratedMealIds.contains(m.id),
  ).toList();

  final timesCooked = cookedMeals.length;

  DateTime? lastCooked;
  for (final m in cookedMeals) {
    if (m.outcomeMarkedAt != null) {
      if (lastCooked == null || m.outcomeMarkedAt!.isAfter(lastCooked)) {
        lastCooked = m.outcomeMarkedAt;
      }
    }
  }
  for (final r in recipeRatings) {
    if (lastCooked == null || r.ratedAt.isAfter(lastCooked)) {
      lastCooked = r.ratedAt;
    }
  }

  final ratingCount = recipeRatings.length;
  final averageStars = ratingCount > 0
      ? recipeRatings.fold<double>(0.0, (sum, r) => sum + r.stars) / ratingCount
      : 0.0;

  return RecipeStats(
    recipeId: recipeId,
    timesCooked: timesCooked,
    lastCookedAt: lastCooked,
    ratingCount: ratingCount,
    averageStars: averageStars,
  );
}
