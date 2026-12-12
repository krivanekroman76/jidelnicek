import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/inventory/domain/inventory_item.dart';
import 'package:jidelnicek/features/planner/domain/inventory_deduction.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';

void main() {
  group('computeInventoryDeduction', () {
    test('deducts inventory correctly with unit conversion and clamps at zero', () {
      final inventory = [
        InventoryItem(id: '1', name: 'Mléko', amount: 1.0, unit: IngredientUnit.l), // 1000 ml
        InventoryItem(id: '2', name: 'Mouka', amount: 200, unit: IngredientUnit.g),
      ];

      final ingredients = [
        Ingredient(name: 'Mléko', amount: 500, unit: IngredientUnit.ml), // 500 ml -> 0.5 l left
        Ingredient(name: 'Mouka', amount: 300, unit: IngredientUnit.g), // 300 g needed, but only 200 g in stock -> clamps at 0
      ];

      final result = computeInventoryDeduction(
        currentInventory: inventory,
        ingredients: ingredients,
      );

      final milk = result.updatedInventory.firstWhere((i) => i.id == '1');
      expect(milk.amount, 0.5); // 0.5 l remaining

      final flour = result.updatedInventory.firstWhere((i) => i.id == '2');
      expect(flour.amount, 0.0); // Clamped at 0
    });

    test('skips incompatible units or missing ingredients', () {
      final inventory = [
        InventoryItem(id: '1', name: 'Jablka', amount: 5, unit: IngredientUnit.pcs),
      ];

      final ingredients = [
        Ingredient(name: 'Jablka', amount: 1, unit: IngredientUnit.kg), // Incompatible unit (pcs vs kg)
        Ingredient(name: 'Cukr', amount: 100, unit: IngredientUnit.g), // Missing item
      ];

      final result = computeInventoryDeduction(
        currentInventory: inventory,
        ingredients: ingredients,
      );

      expect(result.skippedIngredients.length, 2);
      expect(result.updatedInventory.first.amount, 5); // Unchanged
    });
  });
}
