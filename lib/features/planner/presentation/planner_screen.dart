import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../recipes/domain/recipe.dart';
import '../data/planner_providers.dart';
import '../domain/meal_slot.dart';
import '../domain/planned_meal.dart';

/// Weekly meal planner screen displaying Monday through Sunday with 5 slots per day.
class PlannerScreen extends ConsumerWidget {
  const PlannerScreen({super.key});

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
                final mealByDayAndSlot = <(DateTime, MealSlot), PlannedMeal>{
                  for (final meal in meals)
                    (AppDateUtils.dateOnly(meal.date), meal.slot): meal,
                };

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
                                mealForSlot: (slot) =>
                                    mealByDayAndSlot[(day, slot)],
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
    required this.mealForSlot,
  });

  final DateTime day;
  final List<Recipe> recipes;
  final Map<String, Recipe> recipeById;
  final PlannedMeal? Function(MealSlot slot) mealForSlot;

  Future<void> _openPicker(
    BuildContext context,
    WidgetRef ref,
    MealSlot slot,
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
        recipeId: result.recipeId,
        customTitle: result.customTitle?.trim(),
        locked: existing?.locked ?? false,
      );
      await repo.saveMeal(meal);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isToday = AppDateUtils.isSameDay(day, DateTime.now());

    return Card(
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
                      color: isToday ? theme.colorScheme.primary : null,
                    ),
                  ),
                ),
                if (isToday)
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
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            for (var i = 0; i < MealSlot.values.length; i++) ...[
              if (i > 0) const Divider(height: 1),
              _MealSlotRow(
                slot: MealSlot.values[i],
                meal: mealForSlot(MealSlot.values[i]),
                recipeById: recipeById,
                onPick: () => _openPicker(
                  context,
                  ref,
                  MealSlot.values[i],
                  mealForSlot(MealSlot.values[i]),
                ),
                onToggleLock: (meal) {
                  ref
                      .read(plannerRepositoryProvider)
                      .setMealLocked(meal.id, !meal.locked);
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

class _MealSlotRow extends StatelessWidget {
  const _MealSlotRow({
    required this.slot,
    required this.meal,
    required this.recipeById,
    required this.onPick,
    required this.onToggleLock,
    required this.onOpenRecipe,
  });

  final MealSlot slot;
  final PlannedMeal? meal;
  final Map<String, Recipe> recipeById;
  final VoidCallback onPick;
  final ValueChanged<PlannedMeal> onToggleLock;
  final ValueChanged<String> onOpenRecipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentMeal = meal;
    final linkedRecipe = currentMeal?.recipeId != null
        ? recipeById[currentMeal!.recipeId!]
        : null;
    final customTitle = currentMeal?.customTitle;
    final hasContent =
        linkedRecipe != null || (customTitle != null && customTitle.isNotEmpty);

    return InkWell(
      onTap: onPick,
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        child: Row(
          children: [
            SizedBox(
              width: 118,
              child: Text(
                slot.label,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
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
                              linkedRecipe.title,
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
                          customTitle!,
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
            if (currentMeal != null) ...[
              IconButton(
                tooltip: AppStrings.editSlotTooltip,
                icon: const Icon(Icons.edit_outlined, size: 18),
                visualDensity: VisualDensity.compact,
                onPressed: onPick,
              ),
              IconButton(
                tooltip: currentMeal.locked
                    ? AppStrings.unlockMeal
                    : AppStrings.lockMeal,
                icon: Icon(
                  currentMeal.locked ? Icons.lock : Icons.lock_open_outlined,
                  size: 18,
                  color: currentMeal.locked
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurfaceVariant,
                ),
                visualDensity: VisualDensity.compact,
                onPressed: () => onToggleLock(currentMeal),
              ),
            ] else
              Icon(
                Icons.add,
                size: 18,
                color: theme.colorScheme.outline,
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
    this.clear = false,
  });

  final String? recipeId;
  final String? customTitle;
  final bool clear;
}

class _MealPickerDialog extends StatefulWidget {
  const _MealPickerDialog({
    required this.day,
    required this.slot,
    required this.recipes,
    required this.existing,
  });

  final DateTime day;
  final MealSlot slot;
  final List<Recipe> recipes;
  final PlannedMeal? existing;

  @override
  State<_MealPickerDialog> createState() => _MealPickerDialogState();
}

class _MealPickerDialogState extends State<_MealPickerDialog> {
  late bool _useCustomMode;
  late TextEditingController _customController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    final existingCustom = widget.existing?.customTitle ?? '';
    _useCustomMode =
        widget.existing != null && widget.existing?.recipeId == null && existingCustom.isNotEmpty;
    _customController = TextEditingController(text: existingCustom);
  }

  @override
  void dispose() {
    _customController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredRecipes = widget.recipes.where((recipe) {
      final q = _searchQuery.trim().toLowerCase();
      if (q.isEmpty) return true;
      return recipe.title.toLowerCase().contains(q) ||
          recipe.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();

    return AlertDialog(
      title: Text('${widget.slot.label} • ${AppDateUtils.formatDayHeader(widget.day)}'),
      content: SizedBox(
        width: 440,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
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
                    Navigator.of(context)
                        .pop(_MealPickerResult(customTitle: value.trim()));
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
                constraints: const BoxConstraints(maxHeight: 280),
                child: widget.recipes.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Text(
                          AppStrings.noSavedRecipesForPicker,
                          textAlign: TextAlign.center,
                        ),
                      )
                    : filteredRecipes.isEmpty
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
                              final isSelected =
                                  widget.existing?.recipeId == recipe.id;
                              return ListTile(
                                title: Text(recipe.title),
                                subtitle: recipe.courses.isNotEmpty
                                    ? Text(
                                        recipe.courses
                                            .map((c) => c.label)
                                            .join(', '),
                                      )
                                    : null,
                                trailing: isSelected
                                    ? const Icon(Icons.check)
                                    : null,
                                onTap: () => Navigator.of(context).pop(
                                  _MealPickerResult(recipeId: recipe.id),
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
            onPressed: () => Navigator.of(context)
                .pop(const _MealPickerResult(clear: true)),
            child: const Text(AppStrings.clearSlot),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text(AppStrings.cancel),
        ),
        if (_useCustomMode)
          FilledButton(
            onPressed: () {
              final text = _customController.text.trim();
              if (text.isEmpty) return;
              Navigator.of(context).pop(_MealPickerResult(customTitle: text));
            },
            child: const Text(AppStrings.save),
          ),
      ],
    );
  }
}
