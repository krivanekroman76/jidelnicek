import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/utils/date_utils.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';

void main() {
  test('Date-only arithmetic across DST transitions does not shift days', () {
    // Czech DST spring transition 2026-03-29
    final dstSpringDayBefore = DateTime(2026, 3, 28);
    final dstSpringNextDay = AppDateUtils.dateOnly(dstSpringDayBefore.add(const Duration(days: 1)));
    expect(dstSpringNextDay.year, 2026);
    expect(dstSpringNextDay.month, 3);
    expect(dstSpringNextDay.day, 29);

    // Czech DST autumn transition 2026-10-25
    final dstAutumnDayBefore = DateTime(2026, 10, 24);
    final dstAutumnNextDay = AppDateUtils.dateOnly(dstAutumnDayBefore.add(const Duration(days: 1)));
    expect(dstAutumnNextDay.year, 2026);
    expect(dstAutumnNextDay.month, 10);
    expect(dstAutumnNextDay.day, 25);

    // Year boundary transition 2026-12-30 to 2027-01-03
    var d = DateTime(2026, 12, 30);
    final dates = <DateTime>[];
    for (var i = 0; i < 5; i++) {
      dates.add(AppDateUtils.dateOnly(d));
      d = d.add(const Duration(days: 1));
    }
    expect(dates.map((dt) => AppDateUtils.toStorageDate(dt)).toList(), [
      '2026-12-30',
      '2026-12-31',
      '2027-01-01',
      '2027-01-02',
      '2027-01-03',
    ]);
  });

  test('Shopping list counts batch ingredients once at prepDate and skips leftovers', () {
    final monday = DateTime(2026, 4, 6);
    final tuesday = DateTime(2026, 4, 7);

    final batchRecipe = Recipe(
      id: 'batch_goulash',
      title: 'Hovězí guláš',
      courses: const {MealSlot.lunch},
      role: DishRole.main,
      prepType: PrepType.cook,
      shelfLifeDays: 3,
      mealsPerBatch: 2,
      ingredients: const [
        Ingredient(name: 'Hovězí maso', amount: 800, unit: IngredientUnit.g),
      ],
      steps: const [],
      createdAt: monday,
    );

    // Monday meal (isLeftover: false) and Tuesday meal (isLeftover: true)
    final meals = [
      PlannedMeal(
        id: 'm1',
        date: monday,
        slot: MealSlot.lunch,
        role: DishRole.main,
        recipeId: 'batch_goulash',
        isLeftover: false,
      ),
      PlannedMeal(
        id: 'm2',
        date: tuesday,
        slot: MealSlot.lunch,
        role: DishRole.main,
        recipeId: 'batch_goulash',
        isLeftover: true,
      ),
    ];

    final result = computeShoppingNeeds(
      plannedMeals: meals,
      recipes: [batchRecipe],
      inventory: const [],
      lots: const [],
      perishableProfiles: const [],
      staples: const [],
      shopSchedule: const ShopSchedule(),
      range: DateRange(monday, tuesday),
      now: monday,
      mealTimes: const {},
    );

    // Hovězí maso should be needed ONCE (800 g), not twice (1600 g)
    // Arithmetic: 1 meal * 800 g = 800 g (leftover meal is ignored)
    expect(result.needLines.length, 1);
    expect(result.needLines.first.needed, 800.0);
  });
}
