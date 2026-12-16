import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_item.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';

void main() {
  final monday = DateTime(2026, 4, 6);
  final tuesday = DateTime(2026, 4, 7);
  final wednesday = DateTime(2026, 4, 8);
  final range = DateRange(monday, DateTime(2026, 4, 12));

  final recipeA = Recipe(
    id: 'recipe_a',
    title: 'Recipe A',
    ingredients: [
      Ingredient(name: 'Mléko', amount: 500, unit: IngredientUnit.ml),
      Ingredient(name: 'Jablka', amount: 2, unit: IngredientUnit.pcs),
    ],
    steps: const [],
    createdAt: DateTime.now(),
  );

  final recipeB = Recipe(
    id: 'recipe_b',
    title: 'Recipe B',
    ingredients: [
      Ingredient(name: 'mléko', amount: 0.5, unit: IngredientUnit.l),
    ],
    steps: const [],
    createdAt: DateTime.now(),
  );

  final meals = [
    PlannedMeal(id: 'm1', date: monday, slot: MealSlot.lunch, recipeId: 'recipe_a'),
    PlannedMeal(id: 'm2', date: wednesday, slot: MealSlot.dinner, recipeId: 'recipe_b'),
  ];

  test('consumes inventory chronologically and records firstNeededDate when inventory runs out', () {
    // Inventory has 500 ml milk (enough for Monday meal, but runs out by Wednesday)
    final inventory = [
      InventoryItem(id: 'inv1', name: 'Mléko', amount: 0.5, unit: IngredientUnit.l),
    ];

    final result = computeShoppingNeeds(
      plannedMeals: meals,
      recipes: [recipeA, recipeB],
      inventory: inventory,
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(),
      range: range,
      now: monday,
      mealTimes: const {},
      deductInventory: true,
    );

    final milkLine = result.needLines.firstWhere((l) => l.name.toLowerCase() == 'mléko');
    expect(milkLine.needed, 1000); // 500 ml + 500 ml
    expect(milkLine.inStock, 500);
    expect(milkLine.toBuy, 500);
    expect(milkLine.firstNeededDate, wednesday); // Ran out on Wednesday!
  });

  test('reports incompatible units as separate lines', () {
    final recipeIncompatible = Recipe(
      id: 'recipe_inc',
      title: 'Inc',
      ingredients: [
        Ingredient(name: 'Jablka', amount: 1, unit: IngredientUnit.kg),
      ],
      steps: const [],
      createdAt: DateTime.now(),
    );

    final mealInc = PlannedMeal(
      id: 'm3',
      date: tuesday,
      slot: MealSlot.breakfast,
      recipeId: 'recipe_inc',
    );

    final result = computeShoppingNeeds(
      plannedMeals: [meals[0], mealInc],
      recipes: [recipeA, recipeIncompatible],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(),
      range: range,
      now: monday,
      mealTimes: const {},
    );

    final appleLines = result.needLines.where((l) => l.name.toLowerCase() == 'jablka').toList();
    expect(appleLines.length, 2); // 2 pcs and 1 kg as separate lines
  });

  test('computes buyByDate correctly considering shop closures', () {
    // Sunday (Apr 12) and Wednesday (Apr 8) closed
    final schedule = ShopSchedule(
      closedWeekdays: const {7}, // Sunday
      closedDates: [ShopClosedDate(id: 'd1', date: wednesday, name: 'Svátek')],
    );

    final result = computeShoppingNeeds(
      plannedMeals: [meals[1]], // Wednesday meal
      recipes: [recipeB],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: schedule,
      range: range,
      now: monday,
      mealTimes: const {},
    );

    final milkLine = result.needLines.first;
    expect(milkLine.firstNeededDate, wednesday);
    expect(milkLine.buyByDate, tuesday); // Tuesday is the last open date on/before Wednesday
  });
}
