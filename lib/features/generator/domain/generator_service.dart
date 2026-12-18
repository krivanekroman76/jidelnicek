import 'dart:math';
import 'package:flutter/material.dart';

import '../../../core/utils/date_utils.dart';
import '../../../core/utils/unit_converter.dart';
import '../../inventory/domain/inventory_item.dart';
import '../../planner/domain/meal_slot.dart';
import '../../planner/domain/meal_timing.dart';
import '../../planner/domain/planned_meal.dart';
import '../../planner/domain/planner_day_info.dart';
import '../../recipes/domain/dish_role.dart';
import '../../recipes/domain/recipe.dart';
import '../../recipes/domain/recipe_stats.dart';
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

/// A single generated meal proposal for a date, slot, and dish role.
@immutable
class Proposal {
  const Proposal({
    required this.date,
    required this.slot,
    required this.role,
    this.recipeId,
    required this.reason,
    this.note,
  });

  final DateTime date;
  final MealSlot slot;
  final DishRole role;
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
    this.recipeStatsMap = const {},
    this.staplesNormalizedNames = const {},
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
  final Map<String, RecipeStats> recipeStatsMap;
  final Set<String> staplesNormalizedNames;
  final Map<(DateTime, MealSlot, DishRole), Set<String>> rejectedByCell;
  final Set<(DateTime, MealSlot, DishRole)>? restrictToCells;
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
  static const double recencyPenaltyFactor = 2.0;
  static const double inventoryBonus = 15.0;
  static const double closedShopInventoryBonus = 10.0;
}

/// Rating weight constants.
class RatingWeightConstants {
  static const double highRatingBonus = 10.0;
  static const double lowRatingPenalty = 15.0;
}

/// Pairing penalty constants between soup and main course.
class PairingPenaltyConstants {
  static const double tagOverlapPenalty = 3.0;
  static const double ingredientOverlapPenalty = 2.0;
}

/// Computes pairing penalty between a soup and main course recipe.
double computePairingPenalty({
  required Recipe soup,
  required Recipe main,
  Set<String> stapleNormalizedNames = const {},
}) {
  double penalty = 0.0;
  final sharedTags = soup.tags.toSet().intersection(main.tags.toSet());
  penalty += sharedTags.length * PairingPenaltyConstants.tagOverlapPenalty;

  final soupIngs = soup.ingredients
      .map((i) => UnitConverter.normalizeName(i.name))
      .where((n) => !stapleNormalizedNames.contains(n))
      .toSet();
  final mainIngs = main.ingredients
      .map((i) => UnitConverter.normalizeName(i.name))
      .where((n) => !stapleNormalizedNames.contains(n))
      .toSet();
  final sharedIngs = soupIngs.intersection(mainIngs);
  penalty += sharedIngs.length * PairingPenaltyConstants.ingredientOverlapPenalty;

  return penalty;
}

/// Pure function computing score for a [recipe] at [cellDate], [slot], and [role].
double computeRecipeScore({
  required Recipe recipe,
  required DateTime cellDate,
  required MealSlot slot,
  required DishRole role,
  required List<PlannedMeal> contextMeals,
  required List<Proposal> currentRunProposals,
  required List<InventoryItem> inventory,
  required ShopSchedule shopSchedule,
  required int repetitionWindowDays,
  RecipeStats? recipeStats,
  Recipe? pairedSoupRecipe,
  Set<String> stapleNormalizedNames = const {},
}) {
  final targetDate = AppDateUtils.dateOnly(cellDate);

  DateTime? lastUsedDate;
  for (final meal in contextMeals) {
    if (meal.slot == slot && meal.role == role && meal.recipeId == recipe.id) {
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
    if (prop.slot == slot && prop.role == role && prop.recipeId == recipe.id) {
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

  // Personal Rating Weight
  if (recipeStats != null && recipeStats.ratingCount > 0) {
    if (recipeStats.averageStars >= 4.0) {
      score += RatingWeightConstants.highRatingBonus;
    } else if (recipeStats.averageStars <= 2.0) {
      score -= RatingWeightConstants.lowRatingPenalty;
    }
  }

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

    final dayInfo = computePlannerDayInfo(
      date: targetDate,
      now: targetDate,
      schedule: shopSchedule,
    );
    if (dayInfo.shopClosed) {
      score += GeneratorScoringWeights.closedShopInventoryBonus;
    }
  }

  if (role == DishRole.main && pairedSoupRecipe != null) {
    final penalty = computePairingPenalty(
      soup: pairedSoupRecipe,
      main: recipe,
      stapleNormalizedNames: stapleNormalizedNames,
    );
    score -= penalty;
  }

  return max(1.0, score);
}

/// Core generator service executing meal plan generation according to request rules.
GenerationResult generateMealPlan(GenerationRequest request) {
  final proposals = <Proposal>[];
  final warnings = <String>[];

  final existingByCellRole = <(DateTime, MealSlot, DishRole), PlannedMeal>{
    for (final m in request.existingMeals)
      (AppDateUtils.dateOnly(m.date), m.slot, m.role): m,
  };

  final allProposalsSoFar = <Proposal>[];
  final recipeById = {for (final r in request.recipes) r.id: r};

  for (var i = 0; i < request.dayCount; i++) {
    final currentDate = AppDateUtils.dateOnly(request.startDate.add(Duration(days: i)));
    final weekday = currentDate.weekday; // 1 = Monday .. 7 = Sunday
    final profile = request.settings.getProfileForWeekday(weekday);

    for (final slot in MealSlot.values) {
      if (!request.slotsToGenerate.contains(slot)) continue;

      Set<DishRole> rolesForSlot;
      if (slot == MealSlot.lunch) {
        rolesForSlot = profile.lunchRoles;
      } else if (slot == MealSlot.dinner) {
        rolesForSlot = profile.dinnerRoles;
      } else {
        rolesForSlot = {DishRole.main};
      }

      if (!rolesForSlot.contains(DishRole.main) && !rolesForSlot.contains(DishRole.soup)) {
        rolesForSlot = {...rolesForSlot, DishRole.main};
      }

      final orderedRoles = DishRole.values.where((r) => rolesForSlot.contains(r)).toList();
      Recipe? proposedSoupRecipe;

      for (final role in orderedRoles) {
        final cellKey = (currentDate, slot, role);

        if (request.restrictToCells != null && !request.restrictToCells!.contains(cellKey)) {
          continue;
        }

        if (isMealPast(date: currentDate, slot: slot, now: request.now, mealTimes: request.mealTimes)) {
          continue;
        }

        final existingMeal = existingByCellRole[cellKey];
        if (existingMeal != null && existingMeal.locked) {
          if (existingMeal.recipeId != null) {
            final rec = recipeById[existingMeal.recipeId!];
            if (rec != null && role == DishRole.soup) {
              proposedSoupRecipe = rec;
            }
          }
          continue;
        }
        if (existingMeal != null && !request.overwriteUnlocked) {
          if (existingMeal.recipeId != null) {
            final rec = recipeById[existingMeal.recipeId!];
            if (rec != null && role == DishRole.soup) {
              proposedSoupRecipe = rec;
            }
          }
          continue;
        }

        final validCandidates = request.recipes.where((r) {
          if (r.courses.isEmpty || !r.courses.contains(slot)) return false;
          final canFill = (r.role == role) || (role == DishRole.main && r.standalone);
          if (!canFill) return false;

          final rejected = request.rejectedByCell[cellKey];
          if (rejected != null && rejected.contains(r.id)) return false;

          // Check rating threshold
          if (request.settings.minRatingThreshold > 0) {
            final stats = request.recipeStatsMap[r.id];
            if (stats != null && stats.ratingCount > 0 && stats.averageStars < request.settings.minRatingThreshold) {
              return false;
            }
          }

          return true;
        }).toList();

        if (validCandidates.isEmpty) {
          proposals.add(
            Proposal(
              date: currentDate,
              slot: slot,
              role: role,
              recipeId: null,
              reason: GenerationReason.none,
              note: 'Žádné vhodné recepty pro roli ${role.name}.',
            ),
          );
          warnings.add('Pro den ${AppDateUtils.toStorageDate(currentDate)}, slot ${slot.name}, role ${role.name} nebyly nalezeny žádné recepty.');
          continue;
        }

        String? chosenRecipeId;
        GenerationReason reason = GenerationReason.normal;

        if (profile.mode == DayMode.conservative && role == DishRole.main) {
          final poolIds = profile.templatePools[slot] ?? const [];
          if (poolIds.isNotEmpty) {
            final poolCandidates = validCandidates
                .where((r) => poolIds.contains(r.id))
                .toList();

            if (poolCandidates.isNotEmpty) {
              poolCandidates.sort((a, b) {
                final lastA = _getLastUsageDaysAgo(a.id, slot, role, currentDate, request.existingMeals, allProposalsSoFar);
                final lastB = _getLastUsageDaysAgo(b.id, slot, role, currentDate, request.existingMeals, allProposalsSoFar);
                return lastB.compareTo(lastA);
              });
              chosenRecipeId = poolCandidates.first.id;
              reason = GenerationReason.template;
            }
          }
        } else if (profile.mode == DayMode.experimental &&
            (slot == MealSlot.lunch || slot == MealSlot.dinner) &&
            role == DishRole.main) {
          final untried = validCandidates.where((r) => !r.cooked).toList();
          if (untried.isNotEmpty) {
            final chosen = untried[request.random.nextInt(untried.length)];
            chosenRecipeId = chosen.id;
            reason = GenerationReason.experiment;
          }
        }

        if (chosenRecipeId == null) {
          final scored = validCandidates.map((r) {
            final stats = request.recipeStatsMap[r.id];
            final score = computeRecipeScore(
              recipe: r,
              cellDate: currentDate,
              slot: slot,
              role: role,
              contextMeals: request.existingMeals,
              currentRunProposals: allProposalsSoFar,
              inventory: request.inventory,
              shopSchedule: request.shopSchedule,
              repetitionWindowDays: request.settings.repetitionWindowDays,
              recipeStats: stats,
              pairedSoupRecipe: role == DishRole.main ? proposedSoupRecipe : null,
              stapleNormalizedNames: request.staplesNormalizedNames,
            );
            return (recipe: r, score: score);
          }).toList();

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

        final chosenRecipe = recipeById[chosenRecipeId];
        if (chosenRecipe != null && role == DishRole.soup) {
          proposedSoupRecipe = chosenRecipe;
        }

        if (chosenRecipe != null && _isFullyCovered(chosenRecipe, request.inventory)) {
          reason = GenerationReason.fromInventory;
        }

        final proposal = Proposal(
          date: currentDate,
          slot: slot,
          role: role,
          recipeId: chosenRecipeId,
          reason: reason,
        );

        proposals.add(proposal);
        allProposalsSoFar.add(proposal);
      }
    }
  }

  return GenerationResult(proposals: proposals, warnings: warnings);
}

int _getLastUsageDaysAgo(
  String recipeId,
  MealSlot slot,
  DishRole role,
  DateTime currentDate,
  List<PlannedMeal> existingMeals,
  List<Proposal> currentRunProposals,
) {
  final targetDate = AppDateUtils.dateOnly(currentDate);
  int? minDays;

  for (final m in existingMeals) {
    if (m.slot == slot && m.role == role && m.recipeId == recipeId) {
      final d = AppDateUtils.dateOnly(m.date);
      final diff = targetDate.difference(d).inDays.abs();
      if (minDays == null || diff < minDays) {
        minDays = diff;
      }
    }
  }

  for (final p in currentRunProposals) {
    if (p.slot == slot && p.role == role && p.recipeId == recipeId) {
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
