import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/generator/domain/generator_settings.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  final now = DateTime(2026, 4, 6); // Monday
  final recipes = build40TestRecipes();

  test('Generator invariants over 200 seeds (1-day, 7-day, 30-day ranges)', () {
    final settings = GeneratorSettings(
      repetitionWindowDays: 7,
      dayProfiles: {
        1: const DayProfile(
          weekday: 1,
          mode: DayMode.normal,
          lunchRoles: {DishRole.soup, DishRole.main},
        ),
      },
    );

    final ranges = [1, 7, 30];

    for (final dayCount in ranges) {
      for (var seed = 1; seed <= 200; seed++) {
        final req = GenerationRequest(
          startDate: now,
          dayCount: dayCount,
          slotsToGenerate: Set.from(MealSlot.values),
          overwriteUnlocked: true,
          existingMeals: [],
          recipes: recipes,
          inventory: [],
          shopSchedule: const ShopSchedule(),
          settings: settings,
          now: now,
          mealTimes: const {},
          random: Random(seed),
        );

        final result = generateMealPlan(req);

        // Invariants:
        // 1. Result should never be null and never throw
        expect(result.proposals, isNotNull);

        // 2. Role composition respected for proposed recipes
        for (final prop in result.proposals) {
          if (prop.recipeId != null) {
            final rec = recipes.firstWhere((r) => r.id == prop.recipeId);
            final canFill = rec.role == prop.role || (prop.role == DishRole.main && rec.standalone);
            expect(canFill, isTrue, reason: 'Recipe ${rec.id} role ${rec.role} cannot fill proposal role ${prop.role}');
            expect(rec.courses.contains(prop.slot), isTrue, reason: 'Recipe course must match slot');
          }
        }
      }
    }
  });

  test('Generator determinism: same seed gives identical output', () {
    final req1 = GenerationRequest(
      startDate: now,
      dayCount: 7,
      slotsToGenerate: Set.from(MealSlot.values),
      overwriteUnlocked: true,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: now,
      mealTimes: const {},
      random: Random(12345),
    );

    final req2 = GenerationRequest(
      startDate: now,
      dayCount: 7,
      slotsToGenerate: Set.from(MealSlot.values),
      overwriteUnlocked: true,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: now,
      mealTimes: const {},
      random: Random(12345),
    );

    final res1 = generateMealPlan(req1);
    final res2 = generateMealPlan(req2);

    expect(res1.proposals.length, res2.proposals.length);
    for (var i = 0; i < res1.proposals.length; i++) {
      expect(res1.proposals[i].recipeId, res2.proposals[i].recipeId);
      expect(res1.proposals[i].role, res2.proposals[i].role);
    }
  });

  test('Performance check: 30 days x 5 slots generation finishes in under 2 seconds', () {
    final Stopwatch sw = Stopwatch()..start();

    final req = GenerationRequest(
      startDate: now,
      dayCount: 30,
      slotsToGenerate: Set.from(MealSlot.values),
      overwriteUnlocked: true,
      existingMeals: [],
      recipes: recipes,
      inventory: [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: now,
      mealTimes: const {},
      random: Random(42),
    );

    final result = generateMealPlan(req);
    sw.stop();

    expect(result.proposals, isNotEmpty);
    expect(sw.elapsedMilliseconds, lessThan(2000), reason: '30-day generation should take < 2000ms');
  });
}
