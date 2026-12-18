import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/utils/date_utils.dart';
import 'package:jidelnicek/features/generator/data/drift_generator_settings_repository.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/meal_timing.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/data/drift_meal_schedule_repository.dart';
import 'package:jidelnicek/features/settings/data/drift_shop_schedule_repository.dart';
import 'package:jidelnicek/features/settings/domain/czech_holidays.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  test('Czech Easter Sunday and holiday computation test dates 2025-2030', () {
    final expectedEasters = {
      2025: DateTime(2025, 4, 20),
      2026: DateTime(2026, 4, 5),
      2027: DateTime(2027, 3, 28),
      2028: DateTime(2028, 4, 16),
      2029: DateTime(2029, 4, 1),
      2030: DateTime(2030, 4, 21),
    };

    for (final entry in expectedEasters.entries) {
      final year = entry.key;
      final expectedEaster = entry.value;

      final computedEaster = computeEasterSunday(year);
      expect(computedEaster, expectedEaster, reason: 'Easter $year should be $expectedEaster');

      final holidays = getCzechPublicHolidaysForYear(year);

      // Good Friday = Easter - 2 days (date-only)
      final expectedGoodFriday = AppDateUtils.dateOnly(
        DateTime(expectedEaster.year, expectedEaster.month, expectedEaster.day - 2),
      );
      expect(
        holidays.any((h) => AppDateUtils.isSameDay(h.date, expectedGoodFriday)),
        isTrue,
        reason: 'Good Friday for $year should be $expectedGoodFriday',
      );

      // Easter Monday = Easter + 1 day (date-only)
      final expectedEasterMonday = AppDateUtils.dateOnly(
        DateTime(expectedEaster.year, expectedEaster.month, expectedEaster.day + 1),
      );
      expect(
        holidays.any((h) => AppDateUtils.isSameDay(h.date, expectedEasterMonday)),
        isTrue,
        reason: 'Easter Monday for $year should be $expectedEasterMonday',
      );
    }
  });

  test('Settings persistence and reload via in-memory database', () async {
    final db = createTestDatabase();
    addTearDown(db.close);

    final mealRepo = DriftMealScheduleRepository(db);
    final shopRepo = DriftShopScheduleRepository(db);
    final genRepo = DriftGeneratorSettingsRepository(db);

    // 1. Meal end times
    await mealRepo.setMealTime(MealSlot.lunch, const TimeOfDay(hour: 12, minute: 30));
    final mealTimes = await mealRepo.getMealTimes();
    expect(mealTimes[MealSlot.lunch], const TimeOfDay(hour: 12, minute: 30));

    // 2. Shop closed weekdays
    await shopRepo.setClosedWeekdays({6, 7});
    final schedule = await shopRepo.getSchedule();
    expect(schedule.closedWeekdays, {6, 7});

    // 3. Generator settings
    await genRepo.setRepetitionWindowDays(21);
    final genSettings = await genRepo.getSettings();
    expect(genSettings.repetitionWindowDays, 21);
  });

  test('Changing meal end times alters isMealPast evaluation', () {
    final monday = DateTime(2026, 4, 6);
    final now11am = DateTime(2026, 4, 6, 11, 0);

    // End time 10:00 -> at 11:00 meal is past
    final past = isMealPast(
      date: monday,
      slot: MealSlot.morningSnack,
      now: now11am,
      mealTimes: {MealSlot.morningSnack: const TimeOfDay(hour: 10, minute: 0)},
    );
    expect(past, isTrue);

    // End time 12:00 -> at 11:00 meal is NOT past
    final notPast = isMealPast(
      date: monday,
      slot: MealSlot.morningSnack,
      now: now11am,
      mealTimes: {MealSlot.morningSnack: const TimeOfDay(hour: 12, minute: 0)},
    );
    expect(notPast, isFalse);
  });

  test('Closing a weekday changes buyByDate in computeShoppingNeeds', () {
    final monday = DateTime(2026, 4, 6);
    final wednesday = DateTime(2026, 4, 8); // Need date
    final tuesday = DateTime(2026, 4, 7);

    final recipe = Recipe(
      id: 'r1',
      title: 'Recipe',
      courses: {MealSlot.lunch},
      ingredients: const [Ingredient(name: 'Sýr', amount: 100, unit: IngredientUnit.g)],
      steps: const [],
      createdAt: monday,
    );

    final meal = PlannedMeal(
      id: 'm1',
      date: wednesday,
      slot: MealSlot.lunch,
      recipeId: 'r1',
    );

    // Scenario A: Wednesday open -> buyByDate = Wednesday (Apr 8)
    final resOpen = computeShoppingNeeds(
      plannedMeals: [meal],
      recipes: [recipe],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(closedWeekdays: {}),
      range: DateRange(monday, wednesday),
      now: monday,
      mealTimes: const {},
    );
    expect(resOpen.needLines.first.buyByDate, wednesday);

    // Scenario B: Wednesday closed (weekday 3) -> buyByDate shifts to Tuesday (Apr 7)
    final resClosed = computeShoppingNeeds(
      plannedMeals: [meal],
      recipes: [recipe],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(closedWeekdays: {3}),
      range: DateRange(monday, wednesday),
      now: monday,
      mealTimes: const {},
    );
    expect(resClosed.needLines.first.buyByDate, tuesday);
  });
}
