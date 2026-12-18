import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/generator/domain/generator_settings.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/meal_rating.dart';
import 'package:jidelnicek/features/recipes/domain/recipe_stats.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  final now = DateTime(2026, 4, 6);

  test('computeRecipeStats calculates timesCooked, ratingCount, and averageStars correctly', () {
    final meals = [
      PlannedMeal(
        id: 'm1',
        date: now,
        slot: MealSlot.lunch,
        role: DishRole.main,
        recipeId: 'rec_1',
        turnedOutWell: true,
        outcomeMarkedAt: now,
        isLeftover: false,
      ),
      PlannedMeal(
        id: 'm2',
        date: now.add(const Duration(days: 1)),
        slot: MealSlot.lunch,
        role: DishRole.main,
        recipeId: 'rec_1',
        turnedOutWell: true,
        outcomeMarkedAt: now.add(const Duration(days: 1)),
        isLeftover: true, // Leftover should not count as a separate preparation for timesCooked
      ),
    ];

    final ratings = [
      MealRating(
        id: 'rt1',
        plannedMealId: 'm1',
        recipeId: 'rec_1',
        stars: 5,
        note: 'Excellent',
        ratedAt: now,
      ),
      MealRating(
        id: 'rt2',
        plannedMealId: 'm2',
        recipeId: 'rec_1',
        stars: 3,
        note: 'Good',
        ratedAt: now.add(const Duration(days: 1)),
      ),
    ];

    final stats = computeRecipeStats(
      recipeId: 'rec_1',
      meals: meals,
      ratings: ratings,
    );

    // Arithmetic:
    // timesCooked = 1 (m1 is non-leftover and cooked; m2 is leftover so excluded from preparation count)
    // ratingCount = 2
    // averageStars = (5 + 3) / 2 = 4.0
    expect(stats.timesCooked, 1);
    expect(stats.ratingCount, 2);
    expect(stats.averageStars, 4.0);
  });

  test('Generator respects minRatingThreshold exclusion setting', () {
    final recipeBad = createTestRecipe(id: 'bad', title: 'Bad Recipe');
    final recipeGood = createTestRecipe(id: 'good', title: 'Good Recipe');

    final statsMap = {
      'bad': const RecipeStats(recipeId: 'bad', timesCooked: 1, ratingCount: 1, averageStars: 1.0),
      'good': const RecipeStats(recipeId: 'good', timesCooked: 1, ratingCount: 1, averageStars: 5.0),
    };

    final settings = GeneratorSettings(
      minRatingThreshold: 3, // exclude recipes rated below 3 stars
    );

    final req = GenerationRequest(
      startDate: now,
      dayCount: 1,
      slotsToGenerate: {MealSlot.lunch},
      overwriteUnlocked: true,
      existingMeals: [],
      recipes: [recipeBad, recipeGood],
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: settings,
      now: now,
      mealTimes: const {},
      random: Random(42),
      recipeStatsMap: statsMap,
    );

    final result = generateMealPlan(req);
    expect(result.proposals.length, 1);
    expect(result.proposals.first.recipeId, 'good'); // 'bad' is excluded by threshold < 3
  });
}
