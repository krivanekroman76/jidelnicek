import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/generator/domain/generator_settings.dart';
import 'package:jidelnicek/features/inventory/data/drift_inventory_lot_repository.dart';
import 'package:jidelnicek/features/inventory/data/drift_inventory_repository.dart';
import 'package:jidelnicek/features/inventory/data/drift_perishable_profile_repository.dart';
import 'package:jidelnicek/features/inventory/data/drift_staple_repository.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_item.dart';
import 'package:jidelnicek/features/inventory/domain/staple.dart';
import 'package:jidelnicek/features/planner/data/drift_planner_repository.dart';
import 'package:jidelnicek/features/planner/data/planner_providers.dart';
import 'package:jidelnicek/features/planner/domain/inventory_deduction.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/planner/domain/planned_meal.dart';
import 'package:jidelnicek/features/recipes/data/drift_recipe_repository.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/settings/domain/shop_schedule.dart';
import 'package:jidelnicek/features/shopping/domain/compute_shopping_needs.dart';
import '../helpers/test_fixtures.dart';

void main() {
  final monday = DateTime(2026, 4, 6); // Monday

  test('Full lifecycle end-to-end flow: recipe -> generate -> plan -> shop -> mark purchased -> cook & deduct', () async {
    final db = createTestDatabase();
    addTearDown(db.close);

    final recipeRepo = DriftRecipeRepository(db);
    final plannerRepo = DriftPlannerRepository(db);
    final invRepo = DriftInventoryRepository(db);
    final lotRepo = DriftInventoryLotRepository(db);
    final stapleRepo = DriftStapleRepository(db);
    final profileRepo = DriftPerishableProfileRepository(db);

    // 1. Save starter recipe
    final recipe = Recipe(
      id: 'goulash_1',
      title: 'Hovězí guláš',
      servings: 4,
      courses: const {MealSlot.lunch},
      role: DishRole.main,
      ingredients: const [
        Ingredient(name: 'Hovězí maso', amount: 600, unit: IngredientUnit.g),
        Ingredient(name: 'Chléb', amount: 1, unit: IngredientUnit.pcs),
        Ingredient(name: 'Sůl', amount: 10, unit: IngredientUnit.g),
      ],
      steps: const [],
      createdAt: monday,
    );
    await recipeRepo.saveRecipe(recipe);

    // Save staple: Sůl (out)
    await stapleRepo.saveStaple(
      Staple(
        id: 'staple_sul',
        normalizedName: 'sul',
        displayName: 'Sůl',
        status: StapleStatus.out,
        updatedAt: monday,
      ),
    );

    // 2. Generate week's meal plan
    final recipes = await recipeRepo.getRecipes();
    final genReq = GenerationRequest(
      startDate: monday,
      dayCount: 7,
      slotsToGenerate: {MealSlot.lunch},
      overwriteUnlocked: true,
      existingMeals: const [],
      recipes: recipes,
      inventory: const [],
      shopSchedule: const ShopSchedule(),
      settings: const GeneratorSettings(),
      now: monday,
      mealTimes: const {},
      random: Random(42),
    );
    final genResult = generateMealPlan(genReq);
    expect(genResult.proposals, isNotEmpty);

    // 3. Apply proposal to planner database
    final proposal = genResult.proposals.firstWhere((p) => p.recipeId == 'goulash_1');
    final plannedMeal = PlannedMeal(
      id: 'plan_mon_lunch',
      date: proposal.date,
      slot: proposal.slot,
      role: proposal.role,
      recipeId: proposal.recipeId,
      servings: 4,
    );
    await plannerRepo.saveMeal(plannedMeal);

    // 4. Compute shopping needs
    final meals = await plannerRepo.getMealsInRange(monday, monday.add(const Duration(days: 7)));
    final inventoryBefore = await invRepo.getItems();
    final lotsBefore = await lotRepo.getLots();
    final staples = await stapleRepo.getStaples();
    final profiles = await profileRepo.getProfiles();

    final shopNeeds = computeShoppingNeeds(
      plannedMeals: meals,
      recipes: recipes,
      inventory: inventoryBefore,
      lots: lotsBefore,
      perishableProfiles: profiles,
      staples: staples,
      shopSchedule: const ShopSchedule(),
      range: DateRange(monday, monday.add(const Duration(days: 7))),
      now: monday,
      mealTimes: const {},
    );

    expect(shopNeeds.needLines.any((l) => l.name == 'Hovězí maso'), isTrue);
    expect(shopNeeds.stapleLines.any((s) => s.name == 'Sůl' && s.status == StapleStatus.out), isTrue);

    // 5. Mark items purchased: buy Hovězí maso (600 g) into inventory and buy Sůl (set status inStock)
    await invRepo.saveItem(
      InventoryItem(
        id: 'inv_beef',
        name: 'Hovězí maso',
        amount: 600,
        unit: IngredientUnit.g,
        updatedAt: monday,
      ),
    );
    await stapleRepo.setStapleStatus('staple_sul', StapleStatus.inStock);

    final staplesAfterBuy = await stapleRepo.getStaples();
    final sulAfterBuy = staplesAfterBuy.firstWhere((s) => s.id == 'staple_sul');
    expect(sulAfterBuy.status, StapleStatus.inStock);

    // 6. Mark meal cooked ("Povedlo se") and perform inventory deduction
    final currentInventory = await invRepo.getItems();
    final deductionRes = computeInventoryDeduction(
      currentInventory: currentInventory,
      ingredients: recipe.ingredients,
      stapleNormalizedNames: {'sul'},
    );

    for (final updated in deductionRes.updatedInventory) {
      await invRepo.saveItem(updated);
    }
    await plannerRepo.setTurnedOutWell(plannedMeal.id, true, monday);

    // 7. Verify inventory after deduction: Hovězí maso reduced to 0
    final inventoryAfter = await invRepo.getItems();
    final beefAfter = inventoryAfter.firstWhere((i) => i.name == 'Hovězí maso');
    expect(beefAfter.amount, 0.0);
  });
}
