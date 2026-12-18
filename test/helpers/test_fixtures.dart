import 'package:drift/native.dart';
import 'package:jidelnicek/core/database/app_database.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';

AppDatabase createTestDatabase() {
  return AppDatabase(NativeDatabase.memory());
}

Recipe createTestRecipe({
  required String id,
  required String title,
  Set<MealSlot> courses = const {MealSlot.lunch},
  DishRole role = DishRole.main,
  bool standalone = true,
  PrepType prepType = PrepType.cook,
  int? shelfLifeDays,
  int mealsPerBatch = 1,
  List<Ingredient> ingredients = const [],
  List<String> tags = const [],
  bool cooked = false,
  DateTime? createdAt,
}) {
  return Recipe(
    id: id,
    title: title,
    courses: courses,
    role: role,
    standalone: standalone,
    prepType: prepType,
    shelfLifeDays: shelfLifeDays,
    mealsPerBatch: mealsPerBatch,
    ingredients: ingredients,
    tags: tags,
    cooked: cooked,
    createdAt: createdAt ?? DateTime(2026, 4, 6),
  );
}

List<Recipe> build40TestRecipes() {
  final recipes = <Recipe>[];
  final now = DateTime(2026, 4, 6);

  // 10 Soups
  for (var i = 1; i <= 10; i++) {
    recipes.add(
      Recipe(
        id: 'soup_$i',
        title: 'Soup $i',
        courses: const {MealSlot.lunch, MealSlot.dinner},
        role: DishRole.soup,
        standalone: false,
        tags: [i % 2 == 0 ? 'beef' : 'veg'],
        ingredients: [
          Ingredient(name: 'Water', amount: 500, unit: IngredientUnit.ml),
          Ingredient(name: i % 2 == 0 ? 'Beef' : 'Carrot', amount: 100, unit: IngredientUnit.g),
        ],
        steps: const [],
        cooked: i <= 5,
        createdAt: now,
      ),
    );
  }

  // 20 Mains (including standalone and batch recipes)
  for (var i = 1; i <= 20; i++) {
    recipes.add(
      Recipe(
        id: 'main_$i',
        title: 'Main Dish $i',
        courses: const {MealSlot.lunch, MealSlot.dinner},
        role: DishRole.main,
        standalone: true,
        prepType: i % 3 == 0 ? PrepType.bake : PrepType.cook,
        shelfLifeDays: i % 4 == 0 ? 3 : null,
        mealsPerBatch: i % 4 == 0 ? 2 : 1,
        tags: [i % 2 == 0 ? 'beef' : 'chicken'],
        ingredients: [
          Ingredient(name: 'Rice', amount: 150, unit: IngredientUnit.g),
          Ingredient(name: i % 2 == 0 ? 'Beef' : 'Chicken', amount: 200, unit: IngredientUnit.g),
        ],
        steps: const [],
        cooked: i <= 10,
        createdAt: now,
      ),
    );
  }

  // 5 Starters
  for (var i = 1; i <= 5; i++) {
    recipes.add(
      Recipe(
        id: 'starter_$i',
        title: 'Starter $i',
        courses: const {MealSlot.lunch, MealSlot.dinner},
        role: DishRole.starter,
        standalone: false,
        ingredients: [
          Ingredient(name: 'Bread', amount: 1, unit: IngredientUnit.pcs),
        ],
        steps: const [],
        cooked: false,
        createdAt: now,
      ),
    );
  }

  // 5 Desserts
  for (var i = 1; i <= 5; i++) {
    recipes.add(
      Recipe(
        id: 'dessert_$i',
        title: 'Dessert $i',
        courses: const {MealSlot.afternoonSnack, MealSlot.dinner},
        role: DishRole.dessert,
        standalone: true,
        prepType: PrepType.bake,
        shelfLifeDays: 4,
        mealsPerBatch: 4,
        ingredients: [
          Ingredient(name: 'Flour', amount: 200, unit: IngredientUnit.g),
          Ingredient(name: 'Sugar', amount: 100, unit: IngredientUnit.g),
        ],
        steps: const [],
        cooked: false,
        createdAt: now,
      ),
    );
  }

  return recipes;
}
