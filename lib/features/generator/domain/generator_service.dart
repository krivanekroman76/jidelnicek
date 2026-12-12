import 'dart:math';
import 'package:flutter/material.dart';

import '../../../core/utils/date_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../inventory/domain/inventory_item.dart';
import '../../planner/domain/meal_slot.dart';
import '../../planner/domain/meal_timing.dart';
import '../../planner/domain/planned_meal.dart';
import '../../planner/domain/planner_day_info.dart';
import '../../recipes/domain/recipe.dart';
import '../../settings/domain/shop_schedule.dart';
import 'generator_settings.dart';

/// Reason why a recipe was proposed for a cell.
enum GenerationReason {
  template,
  experiment,
  normal,
  fromInventory,
  none,
}

/// A single generated meal proposal for a date and slot.
@immutable
class Proposal {
  const Proposal({
    required this.date,
    required this.slot,
    this.recipeId,
    required this.reason,
    this.note,
  });

  final DateTime date;
  final MealSlot slot;
  final String? recipeId;
  final GenerationReason reason;
  final String? note;
}

/// Request parameters for meal plan generation.
class GenerationRequest {
  GenerationRequest({
    required this.startDate,
    required this.dayCount,
    required this.slotsToGenerate,
    required this.overwriteUnlocked,
    required this.existingMeals,
    required this.recipes,
    required this.inventory,
    required this.shopSchedule,
    required this.settings,
    required this.now,
    required this.mealTimes,
    required this.random,
    this.rejectedByCell = const {},
    this.restrictToCells,
  });

  final DateTime startDate;
  final int dayCount;
  final Set<MealSlot> slotsToGenerate;
  final bool overwriteUnlocked;
  final List<PlannedMeal> existingMeals;
  final List<Recipe> recipes;
  final List<InventoryItem> inventory;
  final ShopSchedule shopSchedule;
  final GeneratorSettings settings;
  final DateTime now;
  final Map<MealSlot, TimeOfDay> mealTimes;
  final Random random;
  final Map<(DateTime, MealSlot), Set<String>> rejectedByCell;
  final Set<(DateTime, MealSlot)>? restrictToCells;
}

/// Result of meal plan generation containing proposals and warnings.
class GenerationResult {
  const GenerationResult({
    required this.proposals,
    required this.warnings,
  });

  final List<Proposal> proposals;
  final List<String> warnings;
}

/// Scoring constants for recipe weighting in normal generation mode.
class GeneratorScoringWeights {
  static const double baseWeight = 10.0;
  static const double recencyPenaltyFactor = 2.0; // Higher penalty for recently used
  static const double inventoryBonus = 15.0; // Bonus if fully covered by inventory
  static const double closedShopInventoryBonus = 10.0; // Extra bonus if shop is closed on that day
}

/// Pure function computing score for a [recipe] at [cellDate] and [slot].
double computeRecipeScore({
  required Recipe recipe,
  required DateTime cellDate,
  required MealSlot slot,
  required List<PlannedMeal> contextMeals,
  required List<Proposal> currentRunProposals,
  required List<InventoryItem> inventory,
  required ShopSchedule shopSchedule,
  required int repetitionWindowDays,
}) {
  final targetDate = AppDateUtils.dateOnly(cellDate);

  // Check last usage within repetitionWindowDays for this slot
  DateTime? lastUsedDate;
  for (final meal in contextMeals) {
    if (meal.slot == slot && meal.recipeId == recipe.id) {
      final d = AppDateUtils.dateOnly(meal.date);
      final diff = targetDate.difference(d).inDays.abs();
      if (diff <= repetitionWindowDays) {
        if (lastUsedDate == null || d.isAfter(lastUsedDate)) {
          lastUsedDate = d;
        }
      }
    }
  }

  for (final prop in currentRunProposals) {
    if (prop.slot == slot && prop.recipeId == recipe.id) {
      final d = AppDateUtils.dateOnly(prop.date);
      final diff = targetDate.difference(d).inDays.abs();
      if (diff <= repetitionWindowDays) {
        if (lastUsedDate == null || d.isAfter(lastUsedDate)) {
          lastUsedDate = d;
        }
      }
    }
  }

  double score = GeneratorScoringWeights.baseWeight;

  if (lastUsedDate != null) {
    final daysAgo = targetDate.difference(lastUsedDate).inDays.abs();
    if (daysAgo < repetitionWindowDays) {
      score -= (repetitionWindowDays - daysAgo) * GeneratorScoringWeights.recencyPenaltyFactor;
    }
  }

  // Check if fully covered by inventory
  var fullyCovered = true;
  for (final ing in recipe.ingredients) {
    final normName = UnitConverter.normalizeName(ing.name);
    var satisfied = false;
    for (final inv in inventory) {
      if (UnitConverter.normalizeName(inv.name) == normName &&
          UnitConverter.areUnitsCompatible(inv.unit, ing.unit)) {
        try {
          final converted = UnitConverter.convertUnitAmount(
            ing.amount,
            ing.unit,
            inv.unit,
          );
          if (inv.amount >= converted) {
            satisfied = true;
            break;
          }
        } catch (_) {}
      }
    }
    if (!satisfied) {
      fullyCovered = false;
      break;
    }
  }

  if (fullyCovered) {
    score += GeneratorScoringWeights.inventoryBonus;

    // Check if shop is closed on cellDate
    final dayInfo = computePlannerDayInfo(
      date: targetDate,
      now: targetDate,
      schedule: shopSchedule,
    );
    if (dayInfo.shopClosed) {
      score += GeneratorScoringWeights.closedShopInventoryBonus;
    }
  }

  return max(1.0, score);
}

/// Core generator service executing meal plan generation according to request rules.
GenerationResult generateMealPlan(GenerationRequest request) {
  final proposals = <Proposal>[];
  final warnings = <String>[];

  final existingByCell = <(DateTime, MealSlot), PlannedMeal>{
    for (final m in request.existingMeals)
      (AppDateUtils.dateOnly(m.date), m.slot): m,
  };

  final allProposalsSoFar = <Proposal>[];

  for (var i = 0; i < request.dayCount; i++) {
    final currentDate = AppDateUtils.dateOnly(request.startDate.add(Duration(days: i)));
    final weekday = currentDate.weekday; // 1 = Monday .. 7 = Sunday
    final profile = request.settings.getProfileForWeekday(weekday);

    for (final slot in MealSlot.values) {
      if (!request.slotsToGenerate.contains(slot)) continue;

      final cellKey = (currentDate, slot);

      // Check restrictToCells if provided
      if (request.restrictToCells != null && !request.restrictToCells!.contains(cellKey)) {
        // Keep existing proposal or existing meal if any
        continue;
      }

      // Never generate for past cells
      if (isMealPast(date: currentDate, slot: slot, now: request.now, mealTimes: request.mealTimes)) {
        continue;
      }

      final existingMeal = existingByCell[cellKey];
      if (existingMeal != null && existingMeal.locked) {
        continue; // Never touch locked meals
      }
      if (existingMeal != null && !request.overwriteUnlocked) {
        continue; // Skip unlocked existing meals if not overwriting
      }

      // Candidates must have this slot in their courses (and courses non-empty)
      final validCandidates = request.recipes.where((r) {
        if (r.courses.isEmpty || !r.courses.contains(slot)) return false;
        final rejected = request.rejectedByCell[cellKey];
        if (rejected != null && rejected.contains(r.id)) return false;
        return true;
      }).toList();

      if (validCandidates.isEmpty) {
        proposals.add(
          Proposal(
            date: currentDate,
            slot: slot,
            recipeId: null,
            reason: GenerationReason.none,
            note: 'Žádné vhodné recepty pro tento chod.',
          ),
        );
        warnings.add('Pro den ${AppDateUtils.toStorageDate(currentDate)}, slot ${slot.name} nebyly nalezeny žádné recepty.');
        continue;
      }

      String? chosenRecipeId;
      GenerationReason reason = GenerationReason.normal;

      if (profile.mode == DayMode.conservative) {
        final poolIds = profile.templatePools[slot] ?? const [];
        if (poolIds.isNotEmpty) {
          // Filter pool recipes that are valid candidates and not rejected
          final poolCandidates = validCandidates
              .where((r) => poolIds.contains(r.id))
              .toList();

          if (poolCandidates.isNotEmpty) {
            // Pick least recently used within repetition window
            poolCandidates.sort((a, b) {
              final lastA = _getLastUsageDaysAgo(a.id, slot, currentDate, request.existingMeals, allProposalsSoFar);
              final lastB = _getLastUsageDaysAgo(b.id, slot, currentDate, request.existingMeals, allProposalsSoFar);
              return lastB.compareTo(lastA); // Descending order (higher days ago = less recently used)
            });
            chosenRecipeId = poolCandidates.first.id;
            reason = GenerationReason.template;
          }
        }
      } else if (profile.mode == DayMode.experimental && (slot == MealSlot.lunch || slot == MealSlot.dinner)) {
        final untried = validCandidates.where((r) => !r.cooked).toList();
        if (untried.isNotEmpty) {
          final chosen = untried[request.random.nextInt(untried.length)];
          chosenRecipeId = chosen.id;
          reason = GenerationReason.experiment;
        } else {
          warnings.add('Experimentální režim: Žádné vyzkoušené/nevyzkoušené recepty pro ${slot.name} dne ${AppDateUtils.toStorageDate(currentDate)}, fallback na normální režim.');
        }
      }

      if (chosenRecipeId == null) {
        // Normal generation mode (or fallback)
        final scored = validCandidates.map((r) {
          final score = computeRecipeScore(
            recipe: r,
            cellDate: currentDate,
            slot: slot,
            contextMeals: request.existingMeals,
            currentRunProposals: allProposalsSoFar,
            inventory: request.inventory,
            shopSchedule: request.shopSchedule,
            repetitionWindowDays: request.settings.repetitionWindowDays,
          );
          return (recipe: r, score: score);
        }).toList();

        // Weighted random selection
        final totalScore = scored.fold(0.0, (sum, item) => sum + item.score);
        var randVal = request.random.nextDouble() * totalScore;
        Recipe? selected;
        for (final item in scored) {
          randVal -= item.score;
          if (randVal <= 0) {
            selected = item.recipe;
            break;
          }
        }
        selected ??= scored.first.recipe;

        chosenRecipeId = selected.id;
        reason = GenerationReason.normal;
      }

      // Check if fully covered by inventory for inventory reason override
      final chosenRecipe = request.recipes.firstWhere((r) => r.id == chosenRecipeId);
      if (_isFullyCovered(chosenRecipe, request.inventory)) {
        reason = GenerationReason.fromInventory;
      }

      final proposal = Proposal(
        date: currentDate,
        slot: slot,
        recipeId: chosenRecipeId,
        reason: reason,
      );

      proposals.add(proposal);
      allProposalsSoFar.add(proposal);
    }
  }

  return GenerationResult(proposals: proposals, warnings: warnings);
}

int _getLastUsageDaysAgo(
  String recipeId,
  MealSlot slot,
  DateTime currentDate,
  List<PlannedMeal> existingMeals,
  List<Proposal> currentRunProposals,
) {
  final targetDate = AppDateUtils.dateOnly(currentDate);
  int? minDays;

  for (final m in existingMeals) {
    if (m.slot == slot && m.recipeId == recipeId) {
      final d = AppDateUtils.dateOnly(m.date);
      final diff = targetDate.difference(d).inDays.abs();
      if (minDays == null || diff < minDays) {
        minDays = diff;
      }
    }
  }

  for (final p in currentRunProposals) {
    if (p.slot == slot && p.recipeId == recipeId) {
      final d = AppDateUtils.dateOnly(p.date);
      final diff = targetDate.difference(d).inDays.abs();
      if (minDays == null || diff < minDays) {
        minDays = diff;
      }
    }
  }

  return minDays ?? 999;
}

bool _isFullyCovered(Recipe recipe, List<InventoryItem> inventory) {
  for (final ing in recipe.ingredients) {
    final normName = UnitConverter.normalizeName(ing.name);
    var satisfied = false;
    for (final inv in inventory) {
      if (UnitConverter.normalizeName(inv.name) == normName &&
          UnitConverter.areUnitsCompatible(inv.unit, ing.unit)) {
        try {
          final converted = UnitConverter.convertUnitAmount(
            ing.amount,
            ing.unit,
            inv.unit,
          );
          if (inv.amount >= converted) {
            satisfied = true;
            break;
          }
        } catch (_) {}
      }
    }
    if (!satisfied) return false;
  }
  return true;
}
