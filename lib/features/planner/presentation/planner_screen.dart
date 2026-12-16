import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants.dart';
import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/number_utils.dart';
import '../../generator/data/generator_settings_providers.dart';
import '../../generator/domain/generator_service.dart';
import '../../generator/domain/generator_settings.dart';
import '../../generator/presentation/generator_dialog.dart';
import '../../generator/presentation/generator_preview_screen.dart';
import '../../inventory/data/inventory_providers.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../recipes/domain/dish_role.dart';
import '../../recipes/domain/recipe.dart';
import '../../settings/data/meal_schedule_providers.dart';
import '../../settings/data/settings_providers.dart';
import '../../settings/data/shop_schedule_providers.dart';
import '../../settings/domain/settings_repository.dart';
import '../../settings/domain/shop_schedule.dart';
import '../../shopping/data/staple_providers.dart';
import '../data/planner_providers.dart';
import '../domain/inventory_deduction.dart';
import '../domain/meal_slot.dart';
import '../domain/meal_timing.dart';
import '../domain/planned_meal.dart';
import '../domain/planner_day_info.dart';

/// Weekly meal planner screen displaying Monday through Sunday with 5 slots per day and multi-role dishes.
class PlannerScreen extends ConsumerWidget {
  const PlannerScreen({super.key});

  Future<void> _openGeneratorDialog(BuildContext context, WidgetRef ref) async {
    final dialogResult = await showDialog<GenerationDialogResult>(
      context: context,
      builder: (_) => const GeneratorDialog(),
    );

    if (dialogResult == null || !context.mounted) return;

    final recipes = ref.read(recipesListProvider).value ?? const [];
    final inventory = ref.read(inventoryListProvider).value ?? const [];
    final schedule =
        ref.read(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final settings =
        ref.read(generatorSettingsStreamProvider).value ?? const GeneratorSettings();
    final mealTimes = ref.read(mealScheduleStreamProvider).value ?? const {};
    final now = ref.read(nowProvider);

    final historyStart = dialogResult.startDate
        .subtract(Duration(days: settings.repetitionWindowDays));
    final historyEnd =
        dialogResult.startDate.add(Duration(days: dialogResult.dayCount));
    final existingMeals = await ref
        .read(plannerRepositoryProvider)
        .getMealsInRange(historyStart, historyEnd);

    final req = GenerationRequest(
      startDate: dialogResult.startDate,
      dayCount: dialogResult.dayCount,
      slotsToGenerate: dialogResult.slotsToGenerate,
      overwriteUnlocked: dialogResult.overwriteUnlocked,
      existingMeals: existingMeals,
      recipes: recipes,
      inventory: inventory,
      shopSchedule: schedule,
      settings: dialogResult.settings,
      now: now,
      mealTimes: mealTimes,
      random: Random(),
    );

    final result = generateMealPlan(req);

    if (!context.mounted) return;
    ref.read(generatorPreviewStateProvider.notifier).set(
          GeneratorPreviewState(
            result: result,
            requestParams: dialogResult,
            existingMeals: existingMeals,
            recipes: recipes,
          ),
        );
    context.push('/planner/preview');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weekStart = ref.watch(selectedWeekStartProvider);
    final days = AppDateUtils.weekDays(weekStart);
    final range = DateRange(days.first, days.last);

    final mealsAsync = ref.watch(mealsInRangeProvider(range));
    final recipesAsync = ref.watch(recipesListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.plannerTitle),
        actions: [
          IconButton(
            tooltip: AppStrings.generateMealPlanButton,
            icon: const Icon(Icons.auto_awesome),
            onPressed: () => _openGeneratorDialog(context, ref),
          ),
          TextButton(
            onPressed: () =>
                ref.read(selectedWeekStartProvider.notifier).goToToday(),
            child: const Text(AppStrings.today),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _WeekHeader(
            weekStart: days.first,
            weekEnd: days.last,
            onPrevious: () =>
                ref.read(selectedWeekStartProvider.notifier).previousWeek(),
            onNext: () =>
                ref.read(selectedWeekStartProvider.notifier).nextWeek(),
          ),
          const Divider(height: 1),
          Expanded(
            child: mealsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('${AppStrings.errorGeneric}\n$error'),
                ),
              ),
              data: (meals) {
                final recipes = recipesAsync.value ?? const <Recipe>[];
                final recipeById = <String, Recipe>{
                  for (final recipe in recipes) recipe.id: recipe,
                };
                final mealsByDayAndSlot = <DateTime, Map<MealSlot, List<PlannedMeal>>>{};
                for (final meal in meals) {
                  final d = AppDateUtils.dateOnly(meal.date);
                  mealsByDayAndSlot.putIfAbsent(d, () => {}).putIfAbsent(meal.slot, () => []).add(meal);
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    const horizontalPadding = 16.0;
                    const spacing = 12.0;
                    final availableWidth =
                        constraints.maxWidth - (horizontalPadding * 2);
                    final columns = availableWidth >= 1120
                        ? 3
                        : (availableWidth >= 680 ? 2 : 1);
                    final cardWidth =
                        (availableWidth - spacing * (columns - 1)) / columns;

                    return SingleChildScrollView(
                      padding: const EdgeInsets.all(horizontalPadding),
                      child: Wrap(
                        spacing: spacing,
                        runSpacing: spacing,
                        children: [
                          for (final day in days)
                            SizedBox(
                              width: cardWidth,
                              child: _DayCard(
                                day: day,
                                recipes: recipes,
                                recipeById: recipeById,
                                mealsForSlot: (slot) =>
                                    mealsByDayAndSlot[day]?[slot] ?? const [],
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekHeader extends StatelessWidget {
  const _WeekHeader({
    required this.weekStart,
    required this.weekEnd,
    required this.onPrevious,
    required this.onNext,
  });

  final DateTime weekStart;
  final DateTime weekEnd;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            tooltip: AppStrings.previousWeek,
            icon: const Icon(Icons.chevron_left),
            onPressed: onPrevious,
          ),
          const SizedBox(width: 8),
          Text(
            AppDateUtils.formatDateRange(weekStart, weekEnd),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: AppStrings.nextWeek,
            icon: const Icon(Icons.chevron_right),
            onPressed: onNext,
          ),
        ],
      ),
    );
  }
}

class _DayCard extends ConsumerWidget {
  const _DayCard({
    required this.day,
    required this.recipes,
    required this.recipeById,
    required this.mealsForSlot,
  });

  final DateTime day;
  final List<Recipe> recipes;
  final Map<String, Recipe> recipeById;
  final List<PlannedMeal> Function(MealSlot slot) mealsForSlot;

  Future<void> _openPicker(
    BuildContext context,
    WidgetRef ref,
    MealSlot slot,
    DishRole role,
    PlannedMeal? existing,
  ) async {
    if (existing != null && existing.locked) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.mealLockedMessage)),
      );
      return;
    }

    final result = await showDialog<_MealPickerResult>(
      context: context,
      builder: (dialogContext) => _MealPickerDialog(
        day: day,
        slot: slot,
        role: role,
        recipes: recipes,
        existing: existing,
      ),
    );

    if (result == null) return;
    final repo = ref.read(plannerRepositoryProvider);

    if (result.clear && existing != null) {
      await repo.deleteMeal(existing.id);
      return;
    }

    if (result.recipeId != null ||
        (result.customTitle != null && result.customTitle!.trim().isNotEmpty)) {
      final meal = PlannedMeal(
        id: existing?.id ?? IdGenerator.nextId(),
        date: day,
        slot: slot,
        role: role,
        recipeId: result.recipeId,
        customTitle: result.customTitle?.trim(),
        locked: existing?.locked ?? false,
        servings: result.servings,
        turnedOutWell: existing?.turnedOutWell ?? false,
        outcomeMarkedAt: existing?.outcomeMarkedAt,
        ingredientsDeductedAt: existing?.ingredientsDeductedAt,
      );
      await repo.saveMeal(meal);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final schedule =
        ref.watch(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final now = ref.watch(nowProvider);

    final dayInfo = computePlannerDayInfo(
      date: day,
      now: now,
      schedule: schedule,
    );

    Color? cardColor;
    if (dayInfo.isToday) {
      cardColor = theme.colorScheme.primaryContainer.withValues(alpha: 0.35);
    } else if (dayInfo.isTomorrow) {
      cardColor = theme.colorScheme.tertiaryContainer.withValues(alpha: 0.35);
    } else if (dayInfo.shopClosed) {
      cardColor = theme.colorScheme.errorContainer.withValues(alpha: 0.3);
    }

    return Card(
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppDateUtils.formatDayHeader(day),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: dayInfo.isToday ? theme.colorScheme.primary : null,
                    ),
                  ),
                ),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    if (dayInfo.isToday)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          AppStrings.today,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    if (dayInfo.isTomorrow)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.tertiaryContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          AppStrings.tomorrow,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onTertiaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    if (dayInfo.shopClosed)
                      Tooltip(
                        message: dayInfo.closedReason ?? AppStrings.shopClosed,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.errorContainer,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: theme.colorScheme.error),
                          ),
                          child: Text(
                            AppStrings.shopClosed,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: theme.colorScheme.onErrorContainer,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < MealSlot.values.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              _MealSlotGroup(
                slot: MealSlot.values[i],
                day: day,
                meals: mealsForSlot(MealSlot.values[i]),
                recipeById: recipeById,
                onPickRole: (role, existing) => _openPicker(
                  context,
                  ref,
                  MealSlot.values[i],
                  role,
                  existing,
                ),
                onToggleLock: (meal) {
                  ref
                      .read(plannerRepositoryProvider)
                      .setMealLocked(meal.id, !meal.locked);
                },
                onDeleteMeal: (meal) {
                  ref.read(plannerRepositoryProvider).deleteMeal(meal.id);
                },
                onOpenRecipe: (recipeId) => context.push('/recipes/$recipeId'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MealSlotGroup extends ConsumerWidget {
  const _MealSlotGroup({
    required this.slot,
    required this.day,
    required this.meals,
    required this.recipeById,
    required this.onPickRole,
    required this.onToggleLock,
    required this.onDeleteMeal,
    required this.onOpenRecipe,
  });

  final MealSlot slot;
  final DateTime day;
  final List<PlannedMeal> meals;
  final Map<String, Recipe> recipeById;
  final void Function(DishRole role, PlannedMeal? existing) onPickRole;
  final ValueChanged<PlannedMeal> onToggleLock;
  final ValueChanged<PlannedMeal> onDeleteMeal;
  final ValueChanged<String> onOpenRecipe;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final sortedMeals = List<PlannedMeal>.from(meals)
      ..sort((a, b) => a.role.index.compareTo(b.role.index));

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox(
                width: 96,
                child: Text(
                  slot.label,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              IconButton(
                tooltip: 'Přidat chod',
                icon: const Icon(Icons.add, size: 16),
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  final existingRoles = {for (final m in sortedMeals) m.role};
                  DishRole targetRole = DishRole.main;
                  for (final r in DishRole.values) {
                    if (!existingRoles.contains(r)) {
                      targetRole = r;
                      break;
                    }
                  }
                  onPickRole(targetRole, null);
                },
              ),
            ],
          ),
          if (sortedMeals.isEmpty)
            InkWell(
              onTap: () => onPickRole(DishRole.main, null),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  AppStrings.addMealHint,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.outline,
                  ),
                ),
              ),
            )
          else
            for (final meal in sortedMeals)
              _MealSlotRowItem(
                slot: slot,
                meal: meal,
                recipeById: recipeById,
                onPick: () => onPickRole(meal.role, meal),
                onToggleLock: () => onToggleLock(meal),
                onDelete: () => onDeleteMeal(meal),
                onOpenRecipe: onOpenRecipe,
              ),
        ],
      ),
    );
  }
}

class _MealSlotRowItem extends ConsumerWidget {
  const _MealSlotRowItem({
    required this.slot,
    required this.meal,
    required this.recipeById,
    required this.onPick,
    required this.onToggleLock,
    required this.onDelete,
    required this.onOpenRecipe,
  });

  final MealSlot slot;
  final PlannedMeal meal;
  final Map<String, Recipe> recipeById;
  final VoidCallback onPick;
  final VoidCallback onToggleLock;
  final VoidCallback onDelete;
  final ValueChanged<String> onOpenRecipe;

  Future<void> _rerollSlot(BuildContext context, WidgetRef ref, PlannedMeal currentMeal) async {
    final inventory = ref.read(inventoryListProvider).value ?? const [];
    final schedule = ref.read(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final settings = ref.read(generatorSettingsStreamProvider).value ?? const GeneratorSettings();
    final mealTimes = ref.read(mealScheduleStreamProvider).value ?? const {};
    final now = ref.read(nowProvider);
    final recipes = ref.read(recipesListProvider).value ?? const [];

    final historyStart = currentMeal.date.subtract(Duration(days: settings.repetitionWindowDays));
    final historyEnd = currentMeal.date.add(const Duration(days: 1));
    final existingMeals = await ref.read(plannerRepositoryProvider).getMealsInRange(historyStart, historyEnd);

    final rejected = <(DateTime, MealSlot, DishRole), Set<String>>{};
    if (currentMeal.recipeId != null) {
      rejected[(AppDateUtils.dateOnly(currentMeal.date), slot, currentMeal.role)] = {currentMeal.recipeId!};
    }

    final req = GenerationRequest(
      startDate: currentMeal.date,
      dayCount: 1,
      slotsToGenerate: {slot},
      overwriteUnlocked: true,
      existingMeals: existingMeals,
      recipes: recipes,
      inventory: inventory,
      shopSchedule: schedule,
      settings: settings,
      now: now,
      mealTimes: mealTimes,
      random: Random(),
      rejectedByCell: rejected,
      restrictToCells: {(AppDateUtils.dateOnly(currentMeal.date), slot, currentMeal.role)},
    );

    final res = generateMealPlan(req);
    if (res.proposals.isEmpty) return;
    final newProp = res.proposals.first;

    final repo = ref.read(plannerRepositoryProvider);
    final previousMeal = currentMeal;

    final updatedMeal = currentMeal.copyWith(
      recipeId: newProp.recipeId,
      clearRecipeId: newProp.recipeId == null,
    );
    await repo.saveMeal(updatedMeal);

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Buňka byla přegenerována.'),
          action: SnackBarAction(
            label: 'Zpět',
            onPressed: () => repo.saveMeal(previousMeal),
          ),
        ),
      );
    }
  }

  Future<void> _handleInventoryDeduction(
    BuildContext context,
    WidgetRef ref,
    PlannedMeal meal,
    Recipe? recipe,
    InventoryDeductionMode mode,
  ) async {
    if (recipe == null || recipe.ingredients.isEmpty) return;

    final recipeServings = recipe.servings > 0 ? recipe.servings : AppConstants.defaultServings;
    final scalingFactor = meal.servings / recipeServings;

    if (mode == InventoryDeductionMode.ask) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text(AppStrings.deductIngredientsTitle),
          content: SizedBox(
            width: 380,
            child: ListView(
              shrinkWrap: true,
              children: [
                for (final ing in recipe.ingredients)
                  ListTile(
                    title: Text(ing.name),
                    trailing: Text(
                      '${NumberUtils.formatAmount(ing.amount * scalingFactor)} ${ing.unit.label}',
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(AppStrings.skipDeductionAction),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text(AppStrings.deductIngredientsAction),
            ),
          ],
        ),
      );

      if (confirmed != true || !context.mounted) return;
    }

    final inventoryRepo = ref.read(inventoryRepositoryProvider);
    final inventory = await inventoryRepo.getItems();

    final scaledIngredients = recipe.ingredients.map((ing) {
      return ing.copyWith(amount: ing.amount * scalingFactor);
    }).toList();

    final staples = ref.read(staplesStreamProvider).value ?? const [];
    final stapleNorms = {for (final s in staples) s.normalizedName};

    final deductionRes = computeInventoryDeduction(
      currentInventory: inventory,
      ingredients: scaledIngredients,
      stapleNormalizedNames: stapleNorms,
    );

    for (final updatedItem in deductionRes.updatedInventory) {
      await inventoryRepo.saveItem(updatedItem);
    }

    await ref.read(plannerRepositoryProvider).setIngredientsDeductedAt(
          meal.id,
          DateTime.now(),
        );

    if (deductionRes.skippedIngredients.isNotEmpty && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Některé suroviny nebyly nalezeny nebo měly nekompatibilní jednotky: ${deductionRes.skippedIngredients.join(', ')}',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final linkedRecipe = meal.recipeId != null
        ? recipeById[meal.recipeId!]
        : null;
    final customTitle = meal.customTitle;
    final hasContent =
        linkedRecipe != null || (customTitle != null && customTitle.isNotEmpty);

    final now = ref.watch(nowProvider);
    final mealTimes = ref.watch(mealScheduleStreamProvider).value ?? const {};
    final isPast = isMealPast(
      date: meal.date,
      slot: slot,
      now: now,
      mealTimes: mealTimes,
    );

    final defaultTime = switch (slot) {
      MealSlot.breakfast => const TimeOfDay(hour: 9, minute: 0),
      MealSlot.morningSnack => const TimeOfDay(hour: 10, minute: 30),
      MealSlot.lunch => const TimeOfDay(hour: 13, minute: 30),
      MealSlot.afternoonSnack => const TimeOfDay(hour: 16, minute: 0),
      MealSlot.dinner => const TimeOfDay(hour: 20, minute: 0),
    };
    final endTime = mealTimes[slot] ?? defaultTime;
    final timeStr =
        '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';

    return InkWell(
      onTap: onPick,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 4),
        child: Row(
          children: [
            Chip(
              label: Text(meal.role.label, style: const TextStyle(fontSize: 10)),
              visualDensity: VisualDensity.compact,
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: linkedRecipe != null
                  ? Align(
                      alignment: Alignment.centerLeft,
                      child: Tooltip(
                        message: AppStrings.openRecipeTooltip,
                        child: InkWell(
                          onTap: () => onOpenRecipe(linkedRecipe.id),
                          borderRadius: BorderRadius.circular(4),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 2,
                              horizontal: 2,
                            ),
                            child: Text(
                              '${linkedRecipe.title} (${meal.servings} p.)',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.primary,
                                fontWeight: FontWeight.w500,
                                decoration: TextDecoration.underline,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ),
                    )
                  : hasContent
                      ? Text(
                          '${customTitle!} (${meal.servings} p.)',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                      : Text(
                          AppStrings.addMealHint,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.outline,
                          ),
                        ),
            ),
            if (hasContent)
              Tooltip(
                message: isPast
                    ? AppStrings.markTurnedOutWell
                    : AppStrings.markTurnedOutWellDisabled(timeStr),
                child: Checkbox(
                  value: meal.turnedOutWell,
                  onChanged: isPast
                      ? (val) async {
                          final isChecked = val ?? false;
                          final repo = ref.read(plannerRepositoryProvider);
                          final recipeRepo = ref.read(recipeRepositoryProvider);

                          await repo.setTurnedOutWell(
                            meal.id,
                            isChecked,
                            isChecked ? DateTime.now() : null,
                          );

                          if (isChecked && meal.recipeId != null) {
                            await recipeRepo.setCooked(
                              meal.recipeId!,
                              true,
                            );

                            if (meal.ingredientsDeductedAt == null) {
                              final deductionMode = ref
                                      .read(inventoryDeductionModeStreamProvider)
                                      .value ??
                                  InventoryDeductionMode.ask;
                              if (deductionMode != InventoryDeductionMode.never) {
                                if (!context.mounted) return;
                                await _handleInventoryDeduction(
                                  context,
                                  ref,
                                  meal,
                                  linkedRecipe,
                                  deductionMode,
                                );
                              }
                            }
                          }
                        }
                      : null,
                ),
              ),
            if (!meal.locked && !isPast)
              IconButton(
                tooltip: AppStrings.rerollAction,
                icon: const Icon(Icons.refresh, size: 16),
                visualDensity: VisualDensity.compact,
                onPressed: () => _rerollSlot(context, ref, meal),
              ),
            IconButton(
              tooltip: AppStrings.editSlotTooltip,
              icon: const Icon(Icons.edit_outlined, size: 16),
              visualDensity: VisualDensity.compact,
              onPressed: onPick,
            ),
            IconButton(
              tooltip: meal.locked
                  ? AppStrings.unlockMeal
                  : AppStrings.lockMeal,
              icon: Icon(
                meal.locked ? Icons.lock : Icons.lock_open_outlined,
                size: 16,
                color: meal.locked
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurfaceVariant,
              ),
              visualDensity: VisualDensity.compact,
              onPressed: onToggleLock,
            ),
            IconButton(
              tooltip: AppStrings.clearSlot,
              icon: const Icon(Icons.delete_outline, size: 16),
              visualDensity: VisualDensity.compact,
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}

class _MealPickerResult {
  const _MealPickerResult({
    this.recipeId,
    this.customTitle,
    this.servings = 4,
    this.clear = false,
  });

  final String? recipeId;
  final String? customTitle;
  final int servings;
  final bool clear;
}

class _MealPickerDialog extends StatefulWidget {
  const _MealPickerDialog({
    required this.day,
    required this.slot,
    required this.role,
    required this.recipes,
    required this.existing,
  });

  final DateTime day;
  final MealSlot slot;
  final DishRole role;
  final List<Recipe> recipes;
  final PlannedMeal? existing;

  @override
  State<_MealPickerDialog> createState() => _MealPickerDialogState();
}

class _MealPickerDialogState extends State<_MealPickerDialog> {
  late bool _useCustomMode;
  late TextEditingController _customController;
  late TextEditingController _servingsController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    final existingCustom = widget.existing?.customTitle ?? '';
    _useCustomMode = widget.existing != null &&
        widget.existing?.recipeId == null &&
        existingCustom.isNotEmpty;
    _customController = TextEditingController(text: existingCustom);
    _servingsController = TextEditingController(
      text: (widget.existing?.servings ?? 4).toString(),
    );
  }

  @override
  void dispose() {
    _customController.dispose();
    _servingsController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  int get _servings {
    return int.tryParse(_servingsController.text) ?? 4;
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = widget.recipes.where((recipe) {
      if (recipe.courses.isNotEmpty && !recipe.courses.contains(widget.slot)) {
        return false;
      }
      final canFill = recipe.role == widget.role ||
          (widget.role == DishRole.main && recipe.standalone);
      if (!canFill) return false;

      final q = _searchQuery.trim().toLowerCase();
      if (q.isEmpty) return true;
      return recipe.title.toLowerCase().contains(q) ||
          recipe.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();

    return AlertDialog(
      title: Text(
        '${widget.slot.label} (${widget.role.label}) • ${AppDateUtils.formatDayHeader(widget.day)}',
      ),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    AppStrings.servingsLabel,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.remove_circle_outline),
                  onPressed: () {
                    final current = _servings;
                    if (current > 1) {
                      setState(() {
                        _servingsController.text = (current - 1).toString();
                      });
                    }
                  },
                ),
                SizedBox(
                  width: 48,
                  child: TextField(
                    controller: _servingsController,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(isDense: true),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle_outline),
                  onPressed: () {
                    final current = _servings;
                    setState(() {
                      _servingsController.text = (current + 1).toString();
                    });
                  },
                ),
              ],
            ),
            const Divider(height: 24),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: false,
                  label: Text(AppStrings.fromRecipesTab),
                  icon: Icon(Icons.menu_book_outlined),
                ),
                ButtonSegment(
                  value: true,
                  label: Text(AppStrings.customMealTab),
                  icon: Icon(Icons.edit_note),
                ),
              ],
              selected: {_useCustomMode},
              onSelectionChanged: (selection) {
                setState(() => _useCustomMode = selection.first);
              },
            ),
            const SizedBox(height: 16),
            if (_useCustomMode)
              TextField(
                controller: _customController,
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: AppStrings.customMealTab,
                  hintText: AppStrings.customMealHint,
                ),
                textCapitalization: TextCapitalization.sentences,
                onSubmitted: (value) {
                  if (value.trim().isNotEmpty) {
                    Navigator.of(context).pop(
                      _MealPickerResult(
                        customTitle: value.trim(),
                        servings: _servings,
                      ),
                    );
                  }
                },
              )
            else ...[
              TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: AppStrings.searchRecipesHint,
                  prefixIcon: Icon(Icons.search),
                ),
                onChanged: (value) => setState(() => _searchQuery = value),
              ),
              const SizedBox(height: 12),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 240),
                child: filteredRecipes.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          AppStrings.noSearchResults,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: filteredRecipes.length,
                        separatorBuilder: (_, _) =>
                            const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final recipe = filteredRecipes[index];
                          return ListTile(
                            title: Text(recipe.title),
                            subtitle: recipe.description.isNotEmpty
                                ? Text(
                                    recipe.description,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  )
                                : null,
                            trailing: recipe.cooked
                                ? Icon(
                                    Icons.verified_outlined,
                                    size: 18,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .primary,
                                  )
                                : null,
                            onTap: () => Navigator.of(context).pop(
                              _MealPickerResult(
                                recipeId: recipe.id,
                                servings: _servings,
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ],
        ),
      ),
      actions: [
        if (widget.existing != null)
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () =>
                Navigator.of(context).pop(const _MealPickerResult(clear: true)),
            child: const Text(AppStrings.clearSlot),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(null),
          child: const Text(AppStrings.cancel),
        ),
        if (_useCustomMode)
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(
              _MealPickerResult(
                customTitle: _customController.text.trim(),
                servings: _servings,
              ),
            ),
            child: const Text(AppStrings.save),
          ),
      ],
    );
  }
}
