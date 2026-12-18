import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';

void main() {
  final monday = DateTime(2026, 4, 6);

  test('Servings scaling linearly adjusts ingredient amounts in computeShoppingNeeds', () {
    // Base recipe serves 4 people with 200 g pasta and 4 eggs (pcs)
    final recipe = Recipe(
      id: 'pasta_4p',
      title: 'Pasta',
      servings: 4,
      courses: const {MealSlot.lunch},
      role: DishRole.main,
      ingredients: const [
        Ingredient(name: 'Těstoviny', amount: 200, unit: IngredientUnit.g),
        Ingredient(name: 'Vejce', amount: 4, unit: IngredientUnit.pcs),
      ],
      steps: const [],
      createdAt: monday,
    );

    // Planned meal for 8 people (servings = 8)
    // Scaling factor = 8 / 4 = 2.0
    // Expected Pasta needed = 200 g * 2.0 = 400 g
    // Expected Vejce needed = 4 pcs * 2.0 = 8 pcs
    final meal = PlannedMeal(
      id: 'm_scaled',
      date: monday,
      slot: MealSlot.lunch,
      role: DishRole.main,
      recipeId: 'pasta_4p',
      servings: 8,
    );

    final result = computeShoppingNeeds(
      plannedMeals: [meal],
      recipes: [recipe],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(),
      range: DateRange(monday, monday),
      now: monday,
      mealTimes: const {},
    );

    final pastaLine = result.needLines.firstWhere((l) => l.name == 'Těstoviny');
    final eggLine = result.needLines.firstWhere((l) => l.name == 'Vejce');

    expect(pastaLine.needed, 400.0);
    expect(eggLine.needed, 8.0);
  });
}
