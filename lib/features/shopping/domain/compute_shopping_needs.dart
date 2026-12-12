import 'package:flutter/material.dart';

import '../../../core/constants.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../inventory/domain/inventory_item.dart';
import '../../planner/data/planner_providers.dart';
import '../../planner/domain/meal_slot.dart';
import '../../planner/domain/meal_timing.dart';
import '../../planner/domain/planned_meal.dart';
import '../../planner/domain/planner_day_info.dart';
import '../../recipes/domain/ingredient.dart';
import '../../recipes/domain/recipe.dart';
import '../../settings/domain/shop_schedule.dart';
import 'shopping_urgency.dart';

/// Represents an aggregated shopping need line computed from planned meals
/// and current inventory state.
@immutable
class ShoppingNeedLine {
  const ShoppingNeedLine({
    required this.name,
    required this.unit,
    required this.needed,
    required this.inStock,
    required this.toBuy,
    required this.firstNeededDate,
    required this.buyByDate,
    required this.urgency,
    required this.isLate,
    this.suggestedDate,
  });

  final String name;
  final IngredientUnit unit;
  final double needed;
  final double inStock;
  final double toBuy;
  final DateTime firstNeededDate;
  final DateTime? buyByDate;
  final ShoppingUrgency urgency;
  final bool isLate;
  final DateTime? suggestedDate;

  ShoppingNeedLine copyWith({
    String? name,
    IngredientUnit? unit,
    double? needed,
    double? inStock,
    double? toBuy,
    DateTime? firstNeededDate,
    DateTime? buyByDate,
    ShoppingUrgency? urgency,
    bool? isLate,
    DateTime? suggestedDate,
  }) {
    return ShoppingNeedLine(
      name: name ?? this.name,
      unit: unit ?? this.unit,
      needed: needed ?? this.needed,
      inStock: inStock ?? this.inStock,
      toBuy: toBuy ?? this.toBuy,
      firstNeededDate: firstNeededDate ?? this.firstNeededDate,
      buyByDate: buyByDate ?? this.buyByDate,
      urgency: urgency ?? this.urgency,
      isLate: isLate ?? this.isLate,
      suggestedDate: suggestedDate ?? this.suggestedDate,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShoppingNeedLine &&
        other.name == name &&
        other.unit == unit &&
        other.needed == needed &&
        other.inStock == inStock &&
        other.toBuy == toBuy &&
        other.firstNeededDate == firstNeededDate &&
        other.buyByDate == buyByDate &&
        other.urgency == urgency &&
        other.isLate == isLate &&
        other.suggestedDate == suggestedDate;
  }

  @override
  int get hashCode => Object.hash(
        name,
        unit,
        needed,
        inStock,
        toBuy,
        firstNeededDate,
        buyByDate,
        urgency,
        isLate,
        suggestedDate,
      );
}

class _VirtualInventoryTracker {
  _VirtualInventoryTracker(InventoryItem item)
      : id = item.id,
        name = item.name,
        normalizedName = UnitConverter.normalizeName(item.name),
        unit = item.unit,
        virtualAmount = item.amount;

  final String id;
  final String name;
  final String normalizedName;
  final IngredientUnit unit;
  double virtualAmount;
}

class _MutableNeedLine {
  _MutableNeedLine({
    required this.displayName,
    required this.unit,
  });

  final String displayName;
  IngredientUnit unit;
  double needed = 0;
  double inStock = 0;
  double toBuy = 0;
  DateTime? firstNeededDate;
}

IngredientUnit _canonicalUnit(IngredientUnit unit) {
  if (unit == IngredientUnit.kg) return IngredientUnit.g;
  if (unit == IngredientUnit.l) return IngredientUnit.ml;
  return unit;
}

/// Computes required shopping lines for [plannedMeals] in [range], consuming
/// virtual [inventory] chronologically when [deductInventory] is `true`,
/// and ignoring past meals based on [now] and [mealTimes].
List<ShoppingNeedLine> computeShoppingNeeds({
  required List<PlannedMeal> plannedMeals,
  required List<Recipe> recipes,
  required List<InventoryItem> inventory,
  required ShopSchedule shopSchedule,
  required DateRange range,
  required DateTime now,
  required Map<MealSlot, TimeOfDay> mealTimes,
  bool deductInventory = true,
}) {
  final today = AppDateUtils.dateOnly(now);
  final effectiveStart = range.start.isBefore(today) ? today : range.start;
  if (effectiveStart.isAfter(range.end)) {
    return const [];
  }

  final recipeById = <String, Recipe>{
    for (final recipe in recipes) recipe.id: recipe,
  };

  // Filter out past meals and meals outside effective range
  final sortedMeals = plannedMeals
      .where((m) {
        final d = AppDateUtils.dateOnly(m.date);
        if (d.isBefore(effectiveStart) || d.isAfter(range.end)) return false;
        if (isMealPast(date: m.date, slot: m.slot, now: now, mealTimes: mealTimes)) {
          return false;
        }
        return true;
      })
      .toList()
    ..sort((a, b) {
      final dateComp = AppDateUtils.dateOnly(a.date)
          .compareTo(AppDateUtils.dateOnly(b.date));
      if (dateComp != 0) return dateComp;
      return a.slot.index.compareTo(b.slot.index);
    });

  // Track virtual inventory state for chronological consumption
  final virtualTracker = deductInventory
      ? inventory.map((item) => _VirtualInventoryTracker(item)).toList()
      : <_VirtualInventoryTracker>[];

  final linesByKey = <String, _MutableNeedLine>{};

  for (final meal in sortedMeals) {
    final recipeId = meal.recipeId;
    if (recipeId == null) continue;
    final recipe = recipeById[recipeId];
    if (recipe == null) continue;

    final mealDate = AppDateUtils.dateOnly(meal.date);
    final recipeServings = recipe.servings > 0 ? recipe.servings : AppConstants.defaultServings;
    final scalingFactor = meal.servings / recipeServings;

    for (final ingredient in recipe.ingredients) {
      final displayName = ingredient.name.trim();
      if (displayName.isEmpty) continue;

      final normName = UnitConverter.normalizeName(displayName);
      final canonicalU = _canonicalUnit(ingredient.unit);

      final neededAmount = UnitConverter.convertUnitAmount(
        ingredient.amount * scalingFactor,
        ingredient.unit,
        canonicalU,
      );

      var remainingToSatisfy = neededAmount;

      if (deductInventory && remainingToSatisfy > 0) {
        for (final inv in virtualTracker) {
          if (inv.virtualAmount <= 0) continue;
          if (inv.normalizedName == normName &&
              UnitConverter.areUnitsCompatible(inv.unit, ingredient.unit)) {
            final invCanonicalU = _canonicalUnit(inv.unit);
            final invAmountInCanonical = UnitConverter.convertUnitAmount(
              inv.virtualAmount,
              inv.unit,
              invCanonicalU,
            );

            if (invAmountInCanonical >= remainingToSatisfy) {
              final consumedInInvUnit = UnitConverter.convertUnitAmount(
                remainingToSatisfy,
                invCanonicalU,
                inv.unit,
              );
              inv.virtualAmount -= consumedInInvUnit;
              remainingToSatisfy = 0;
              break;
            } else {
              remainingToSatisfy -= invAmountInCanonical;
              inv.virtualAmount = 0;
            }
          }
        }
      }

      final key = '$normName::${canonicalU.name}';
      final line = linesByKey.putIfAbsent(
        key,
        () => _MutableNeedLine(displayName: displayName, unit: canonicalU),
      );

      line.needed += neededAmount;
      line.toBuy += remainingToSatisfy;

      // If inventory couldn't cover this need, this is when inventory ran out
      if (remainingToSatisfy > 0) {
        line.firstNeededDate ??= mealDate;
      }
    }
  }

  // Populate total inventory stock available (`inStock`) and set firstNeededDate fallback if needed
  if (deductInventory) {
    for (final line in linesByKey.values) {
      final normName = UnitConverter.normalizeName(line.displayName);
      var totalStock = 0.0;
      for (final inv in inventory) {
        if (UnitConverter.normalizeName(inv.name) == normName &&
            UnitConverter.areUnitsCompatible(inv.unit, line.unit)) {
          try {
            final converted = UnitConverter.convertUnitAmount(
              inv.amount,
              inv.unit,
              line.unit,
            );
            totalStock += converted;
          } catch (_) {}
        }
      }
      line.inStock = totalStock;
      line.firstNeededDate ??= effectiveStart;
    }
  } else {
    for (final line in linesByKey.values) {
      line.inStock = 0;
      line.toBuy = line.needed;
      line.firstNeededDate ??= effectiveStart;
    }
  }

  final result = <ShoppingNeedLine>[];

  for (final line in linesByKey.values) {
    final firstDate = line.firstNeededDate ?? effectiveStart;

    // Calculate buyByDate: last open shop date on or before firstNeededDate (only if toBuy > 0)
    DateTime? buyByDate;
    if (line.toBuy > 0) {
      var checkDate = firstDate;
      for (var i = 0; i < 60; i++) {
        final dayInfo = computePlannerDayInfo(
          date: checkDate,
          now: checkDate,
          schedule: shopSchedule,
        );
        if (!dayInfo.shopClosed) {
          buyByDate = checkDate;
          break;
        }
        checkDate = checkDate.subtract(const Duration(days: 1));
      }
    }

    final urgencyRes = classifyShoppingUrgency(
      buyByDate: buyByDate,
      now: now,
      shopSchedule: shopSchedule,
    );

    result.add(
      ShoppingNeedLine(
        name: line.displayName,
        unit: line.unit,
        needed: line.needed,
        inStock: line.inStock,
        toBuy: line.toBuy,
        firstNeededDate: firstDate,
        buyByDate: buyByDate,
        urgency: urgencyRes.urgency,
        isLate: urgencyRes.isLate,
        suggestedDate: urgencyRes.suggestedDate,
      ),
    );
  }

  result.sort((a, b) {
    if (a.urgency.index != b.urgency.index) {
      return a.urgency.index.compareTo(b.urgency.index);
    }
    final dateComp = a.firstNeededDate.compareTo(b.firstNeededDate);
    if (dateComp != 0) return dateComp;
    return UnitConverter.normalizeName(a.name)
        .compareTo(UnitConverter.normalizeName(b.name));
  });

  return result;
}
