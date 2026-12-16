import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/staple.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';
import 'package:jidelnicek/features/shopping/domain/staple_suggestions.dart';

void main() {
  final now = DateTime(2026, 4, 6); // Monday

  test('computeShoppingNeeds excludes staples from needed/toBuy and outputs staple lines', () {
    final recipe = Recipe(
      id: 'r1',
      title: 'Soup',
      courses: {MealSlot.lunch},
      ingredients: const [
        Ingredient(name: 'Sůl', amount: 5, unit: IngredientUnit.g),
        Ingredient(name: 'Brambory', amount: 500, unit: IngredientUnit.g),
      ],
      steps: const [],
      createdAt: now,
    );

    final meal = PlannedMeal(
      id: 'm1',
      date: now,
      slot: MealSlot.lunch,
      recipeId: 'r1',
    );

    final staples = [
      Staple(
        id: 's1',
        normalizedName: 'sul',
        displayName: 'Sůl',
        status: StapleStatus.out,
        updatedAt: now,
      ),
    ];

    final result = computeShoppingNeeds(
      plannedMeals: [meal],
      recipes: [recipe],
      inventory: [],
      lots: const [],
      perishableProfiles: const [],
      staples: staples,
      shopSchedule: const ShopSchedule(),
      range: DateRange(now, now),
      now: now,
      mealTimes: const {},
    );

    // Brambory should be in needLines
    expect(result.needLines.length, 1);
    expect(result.needLines.first.name, 'Brambory');

    // Sůl should be in stapleLines
    expect(result.stapleLines.length, 1);
    expect(result.stapleLines.first.name, 'Sůl');
    expect(result.stapleLines.first.status, StapleStatus.out);
  });

  test('suggestStaplesFromRecipes suggests missing default staples', () {
    final recipe = Recipe(
      id: 'r1',
      title: 'Cooking',
      courses: {MealSlot.lunch},
      ingredients: const [
        Ingredient(name: 'Sůl', amount: 5, unit: IngredientUnit.g),
        Ingredient(name: 'Olej', amount: 20, unit: IngredientUnit.ml),
        Ingredient(name: 'Unknown Item', amount: 1, unit: IngredientUnit.pcs),
      ],
      steps: const [],
      createdAt: now,
    );

    final existing = {'sul'}; // 'Sůl' already added

    final suggestions = suggestStaplesFromRecipes([recipe], existing);
    expect(suggestions.contains('Olej'), isTrue);
    expect(suggestions.contains('Sůl'), isFalse);
    expect(suggestions.contains('Unknown Item'), isFalse);
  });
}
