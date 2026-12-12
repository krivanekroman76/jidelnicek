import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_settings.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';

void main() {
  final now = DateTime(2026, 4, 6); // Monday
  final recipes = [
    Recipe(
      id: 'r1',
      title: 'Recipe 1',
      courses: {MealSlot.lunch},
      ingredients: const [Ingredient(name: 'Rice', amount: 100, unit: IngredientUnit.g)],
      steps: const [],
      cooked: false,
      createdAt: now,
    ),
    Recipe(
      id: 'r2',
      title: 'Recipe 2',
      courses: {MealSlot.lunch},
      ingredients: const [Ingredient(name: 'Pasta', amount: 100, unit: IngredientUnit.g)],
      steps: const [],
      cooked: true,
      createdAt: now,
    ),
  ];

  test('generateMealPlan runs deterministically with same seed', () {
    final req1 = GenerationRequest(
      startDate: now,
      dayCount: 3,
      slotsToGenerate: {MealSlot.lunch},
      overwriteUnlocked: false,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: now,
      mealTimes: const {},
      random: Random(42),
    );

    final req2 = GenerationRequest(
      startDate: now,
      dayCount: 3,
      slotsToGenerate: {MealSlot.lunch},
      overwriteUnlocked: false,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: now,
      mealTimes: const {},
      random: Random(42),
    );

    final res1 = generateMealPlan(req1);
    final res2 = generateMealPlan(req2);

    expect(res1.proposals.length, res2.proposals.length);
    for (var i = 0; i < res1.proposals.length; i++) {
      expect(res1.proposals[i].recipeId, res2.proposals[i].recipeId);
    }
  });

  test('conservative mode picks from template pool', () {
    final settings = GeneratorSettings(
      dayProfiles: {
        1: DayProfile(
          weekday: 1,
          mode: DayMode.conservative,
          templatePools: {
            MealSlot.lunch: ['r2'],
          },
        ),
      },
    );

    final req = GenerationRequest(
      startDate: now,
      dayCount: 1, // Monday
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
    expect(res.proposals.length, 1);
    expect(res.proposals.first.recipeId, 'r2');
    expect(res.proposals.first.reason, GenerationReason.template);
  });

  test('experimental mode picks untried recipes (cooked == false)', () {
    final settings = GeneratorSettings(
      dayProfiles: {
        1: DayProfile(
          weekday: 1,
          mode: DayMode.experimental,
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
    expect(res.proposals.length, 1);
    expect(res.proposals.first.recipeId, 'r1'); // r1 has cooked == false
    expect(res.proposals.first.reason, GenerationReason.experiment);
  });
}
