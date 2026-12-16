import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_settings.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';

void main() {
  final now = DateTime(2026, 4, 6); // Monday
  final recipes = [
    Recipe(
      id: 'soup1',
      title: 'Tomato Soup',
      courses: {MealSlot.lunch},
      role: DishRole.soup,
      standalone: false,
      tags: const ['tomato'],
      ingredients: const [Ingredient(name: 'Tomato', amount: 200, unit: IngredientUnit.g)],
      steps: const [],
      createdAt: now,
    ),
    Recipe(
      id: 'main1',
      title: 'Pasta',
      courses: {MealSlot.lunch},
      role: DishRole.main,
      standalone: true,
      tags: const ['tomato'],
      ingredients: const [Ingredient(name: 'Pasta', amount: 100, unit: IngredientUnit.g)],
      steps: const [],
      createdAt: now,
    ),
  ];

  test('generateMealPlan generates composition (soup + main) for lunch when configured', () {
    final settings = GeneratorSettings(
      dayProfiles: {
        1: DayProfile(
          weekday: 1,
          lunchRoles: {DishRole.soup, DishRole.main},
        ),
      },
    );

    final req = GenerationRequest(
      startDate: now,
      dayCount: 1,
      slotsToGenerate: {MealSlot.lunch},
      overwriteUnlocked: false,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: settings,
      now: now,
      mealTimes: const {},
      random: Random(1),
    );

    final res = generateMealPlan(req);
    expect(res.proposals.length, 2);
    expect(res.proposals.any((p) => p.role == DishRole.soup), isTrue);
    expect(res.proposals.any((p) => p.role == DishRole.main), isTrue);
  });

  test('computePairingPenalty penalizes shared tags and ingredients', () {
    final penalty = computePairingPenalty(soup: recipes[0], main: recipes[1]);
    expect(penalty, greaterThan(0));
  });
}
