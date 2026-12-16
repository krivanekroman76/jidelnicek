import 'package:flutter/foundation.dart';

import '../../../core/utils/unit_converter.dart';
import '../../inventory/domain/inventory_item.dart';
import '../../recipes/domain/ingredient.dart';

/// Result of processing inventory deductions for cooked meal ingredients.
@immutable
class DeductionResult {
  const DeductionResult({
    required this.updatedInventory,
    required this.skippedIngredients,
  });

  final List<InventoryItem> updatedInventory;
  final List<String> skippedIngredients;
}

/// Computes inventory deductions for a list of recipe [ingredients] against [currentInventory],
/// skipping any ingredients present in [stapleNormalizedNames].
DeductionResult computeInventoryDeduction({
  required List<InventoryItem> currentInventory,
  required List<Ingredient> ingredients,
  Set<String> stapleNormalizedNames = const {},
}) {
  final inventoryMap = currentInventory.map((item) => item.copyWith()).toList();
  final skipped = <String>[];

  for (final ing in ingredients) {
    final normName = UnitConverter.normalizeName(ing.name);
    if (stapleNormalizedNames.contains(normName)) {
      continue; // Staples are never deducted by amount
    }

    InventoryItem? matched;

    for (final inv in inventoryMap) {
      if (UnitConverter.normalizeName(inv.name) == normName &&
          UnitConverter.areUnitsCompatible(inv.unit, ing.unit)) {
        matched = inv;
        break;
      }
    }

    if (matched != null) {
      try {
        final convertedAmount = UnitConverter.convertUnitAmount(
          ing.amount,
          ing.unit,
          matched.unit,
        );
        final newAmount = (matched.amount - convertedAmount).clamp(0.0, double.infinity);

        final index = inventoryMap.indexWhere((i) => i.id == matched!.id);
        if (index != -1) {
          inventoryMap[index] = inventoryMap[index].copyWith(
            amount: newAmount,
            updatedAt: DateTime.now(),
          );
        }
      } catch (_) {
        skipped.add(ing.name);
      }
    } else {
      skipped.add(ing.name);
    }
  }

  return DeductionResult(
    updatedInventory: inventoryMap,
    skippedIngredients: skipped,
  );
}
