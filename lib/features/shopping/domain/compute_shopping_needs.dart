import 'package:flutter/material.dart';

import '../../../core/constants.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../inventory/domain/inventory_item.dart';
import '../../inventory/domain/inventory_lot.dart';
import '../../inventory/domain/perishable_profile.dart';
import '../../inventory/domain/staple.dart';
import '../../inventory/domain/stock_ledger.dart';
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
/// and current inventory state using [StockLedger].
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

/// Represents a staple item needed in shopping (running low or out).
@immutable
class StapleShoppingLine {
  const StapleShoppingLine({
    required this.stapleId,
    required this.name,
    required this.status,
    this.firstNeededDate,
  });

  final String stapleId;
  final String name;
  final StapleStatus status;
  final DateTime? firstNeededDate;
}

/// Combined result of computed shopping needs and staple lines.
@immutable
class ShoppingNeedsResult {
  const ShoppingNeedsResult({
    required this.needLines,
    required this.stapleLines,
  });

  final List<ShoppingNeedLine> needLines;
  final List<StapleShoppingLine> stapleLines;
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

/// Computes required shopping lines and staple lines for [plannedMeals] in [range],
/// using [StockLedger] for chronological FIFO inventory and perishable lot consumption,
/// skipping leftover meals for batch recipes.
ShoppingNeedsResult computeShoppingNeeds({
  required List<PlannedMeal> plannedMeals,
  required List<Recipe> recipes,
  required List<InventoryItem> inventory,
  required List<InventoryLot> lots,
  required List<PerishableProfile> perishableProfiles,
  required List<Staple> staples,
  required ShopSchedule shopSchedule,
  required DateRange range,
  required DateTime now,
  required Map<MealSlot, TimeOfDay> mealTimes,
  bool deductInventory = true,
}) {
  final today = AppDateUtils.dateOnly(now);
  final effectiveStart = range.start.isBefore(today) ? today : range.start;
  if (effectiveStart.isAfter(range.end)) {
    return const ShoppingNeedsResult(needLines: [], stapleLines: []);
  }

  final recipeById = <String, Recipe>{
    for (final recipe in recipes) recipe.id: recipe,
  };

  final stapleMap = <String, Staple>{
    for (final s in staples) s.normalizedName: s,
  };

  final profileMap = <String, PerishableProfile>{
    for (final p in perishableProfiles) p.normalizedName: p,
  };

  final sortedMeals = plannedMeals
      .where((m) {
        // Leftover meals add nothing to shopping needs
        if (m.isLeftover) return false;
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

  final ledger = StockLedger(
    lots: lots,
    plainItems: inventory,
    today: today,
  );

  final linesByKey = <String, _MutableNeedLine>{};
  final stapleUsedDates = <String, DateTime>{};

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

      if (stapleMap.containsKey(normName)) {
        stapleUsedDates.putIfAbsent(normName, () => mealDate);
        continue;
      }

      final canonicalU = _canonicalUnit(ingredient.unit);
      final neededAmount = UnitConverter.convertUnitAmount(
        ingredient.amount * scalingFactor,
        ingredient.unit,
        canonicalU,
      );

      double remainingToSatisfy = neededAmount;
      if (deductInventory && neededAmount > 0) {
        final consumed = ledger.consume(
          ingredient.name,
          neededAmount,
          canonicalU,
          mealDate,
          needsFresh: ingredient.needsFresh,
        );
        remainingToSatisfy = (neededAmount - consumed).clamp(0.0, double.infinity);
      }

      final key = '$normName::${canonicalU.name}';
      final line = linesByKey.putIfAbsent(
        key,
        () => _MutableNeedLine(displayName: displayName, unit: canonicalU),
      );

      line.needed += neededAmount;
      line.toBuy += remainingToSatisfy;

      if (remainingToSatisfy > 0) {
        line.firstNeededDate ??= mealDate;
      }
    }
  }

  // Populate total inStock from initial inventory + lots
  if (deductInventory) {
    for (final line in linesByKey.values) {
      final normName = UnitConverter.normalizeName(line.displayName);
      var totalStock = 0.0;
      for (final inv in inventory) {
        if (UnitConverter.normalizeName(inv.name) == normName &&
            UnitConverter.areUnitsCompatible(inv.unit, line.unit)) {
          try {
            totalStock += UnitConverter.convertUnitAmount(inv.amount, inv.unit, line.unit);
          } catch (_) {}
        }
      }
      for (final lot in lots) {
        if (UnitConverter.normalizeName(lot.displayName) == normName &&
            UnitConverter.areUnitsCompatible(lot.unit, line.unit)) {
          try {
            totalStock += UnitConverter.convertUnitAmount(lot.amount, lot.unit, line.unit);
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

  final needLines = <ShoppingNeedLine>[];

  for (final line in linesByKey.values) {
    final firstDate = line.firstNeededDate ?? effectiveStart;

    DateTime? buyByDate;
    DateTime? suggestedDate;

    final normName = UnitConverter.normalizeName(line.displayName);
    final profile = profileMap[normName];
    if (profile != null && line.toBuy > 0) {
      final notBefore = firstDate.subtract(Duration(days: profile.defaultUsableDays));
      if (notBefore.isAfter(today)) {
        suggestedDate = notBefore;
      }
    }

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

    needLines.add(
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
        suggestedDate: suggestedDate ?? urgencyRes.suggestedDate,
      ),
    );
  }

  needLines.sort((a, b) {
    if (a.urgency.index != b.urgency.index) {
      return a.urgency.index.compareTo(b.urgency.index);
    }
    final dateComp = a.firstNeededDate.compareTo(b.firstNeededDate);
    if (dateComp != 0) return dateComp;
    return UnitConverter.normalizeName(a.name)
        .compareTo(UnitConverter.normalizeName(b.name));
  });

  final stapleLines = <StapleShoppingLine>[];
  for (final staple in staples) {
    if (staple.status == StapleStatus.runningLow ||
        staple.status == StapleStatus.out) {
      stapleLines.add(
        StapleShoppingLine(
          stapleId: staple.id,
          name: staple.displayName,
          status: staple.status,
          firstNeededDate: stapleUsedDates[staple.normalizedName],
        ),
      );
    }
  }

  stapleLines.sort((a, b) {
    if (a.status == StapleStatus.out && b.status != StapleStatus.out) return -1;
    if (a.status != StapleStatus.out && b.status == StapleStatus.out) return 1;
    return a.name.compareTo(b.name);
  });

  return ShoppingNeedsResult(needLines: needLines, stapleLines: stapleLines);
}
