import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/generator/domain/generator_service.dart';
import 'package:jidelnicek/features/planner/domain/meal_slot.dart';
import 'package:jidelnicek/features/recipes/domain/dish_role.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';

void main() {
  final now = DateTime(2026, 4, 6);

  test('computePairingPenalty calculates penalty for overlapping tags and ingredients', () {
    final beefSoup = Recipe(
      id: 'soup1',
      title: 'Hovězí vývar',
      role: DishRole.soup,
      courses: {MealSlot.lunch},
      tags: const ['hovězí', 'tradiční'],
      ingredients: const [
        Ingredient(name: 'Hovězí přední', amount: 300, unit: IngredientUnit.g),
        Ingredient(name: 'Sůl', amount: 5, unit: IngredientUnit.g),
      ],
      steps: const [],
      createdAt: now,
    );

    final beefMain = Recipe(
      id: 'main1',
      title: 'Hovězí guláš',
      role: DishRole.main,
      courses: {MealSlot.lunch},
      tags: const ['hovězí'],
      ingredients: const [
        Ingredient(name: 'Hovězí přední', amount: 500, unit: IngredientUnit.g),
        Ingredient(name: 'Cibule', amount: 200, unit: IngredientUnit.g),
      ],
      steps: const [],
      createdAt: now,
    );

    final penalty = computePairingPenalty(
      soup: beefSoup,
      main: beefMain,
      stapleNormalizedNames: {'sul'},
    );

    // Overlapping tag 'hovězí' (3.0) + overlapping ingredient 'hovězí přední' (2.0) = 5.0 penalty
    expect(penalty, 5.0);
  });
}
