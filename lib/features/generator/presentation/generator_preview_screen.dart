import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/id_generator.dart';
import '../../planner/data/planner_providers.dart';
import '../../planner/domain/meal_slot.dart';
import '../../planner/domain/planned_meal.dart';
import '../../recipes/domain/dish_role.dart';
import '../../recipes/domain/recipe.dart';
import '../../inventory/data/inventory_providers.dart';
import '../../settings/data/meal_schedule_providers.dart';
import '../../settings/data/shop_schedule_providers.dart';
import '../../settings/domain/shop_schedule.dart';
import '../data/generator_settings_providers.dart';
import '../domain/generator_service.dart';
import '../domain/generator_settings.dart';
import 'generator_dialog.dart';

/// State container for generator preview passed via Riverpod provider to GoRouter.
class GeneratorPreviewState {
  const GeneratorPreviewState({
    required this.result,
    required this.requestParams,
    required this.existingMeals,
    required this.recipes,
  });

  final GenerationResult result;
  final GenerationDialogResult requestParams;
  final List<PlannedMeal> existingMeals;
  final List<Recipe> recipes;
}

class GeneratorPreviewNotifier extends Notifier<GeneratorPreviewState?> {
  @override
  GeneratorPreviewState? build() => null;

  void set(GeneratorPreviewState? state) => this.state = state;
}

final generatorPreviewStateProvider =
    NotifierProvider<GeneratorPreviewNotifier, GeneratorPreviewState?>(
  GeneratorPreviewNotifier.new,
);

/// Route wrapper screen for generator preview integrating with GoRouter.
class GeneratorPreviewRouteScreen extends ConsumerWidget {
  const GeneratorPreviewRouteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final previewState = ref.watch(generatorPreviewStateProvider);
    if (previewState == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) context.go('/planner');
      });
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return GeneratorPreviewScreen(
      initialResult: previewState.result,
      requestParams: previewState.requestParams,
      existingMeals: previewState.existingMeals,
      recipes: previewState.recipes,
    );
  }
}

/// Preview screen displaying generated meal proposals before saving them.
class GeneratorPreviewScreen extends ConsumerStatefulWidget {
  const GeneratorPreviewScreen({
    super.key,
    required this.initialResult,
    required this.requestParams,
    required this.existingMeals,
    required this.recipes,
  });

  final GenerationResult initialResult;
  final GenerationDialogResult requestParams;
  final List<PlannedMeal> existingMeals;
  final List<Recipe> recipes;

  @override
  ConsumerState<GeneratorPreviewScreen> createState() =>
      _GeneratorPreviewScreenState();
}

class _GeneratorPreviewScreenState
    extends ConsumerState<GeneratorPreviewScreen> {
  late List<Proposal> proposals;
  late List<String> warnings;
  final Set<(DateTime, MealSlot, DishRole)> selectedCells = {};
  final Map<(DateTime, MealSlot, DishRole), Set<String>> rejectedByCell = {};

  @override
  void initState() {
    super.initState();
    proposals = List.from(widget.initialResult.proposals);
    warnings = List.from(widget.initialResult.warnings);
  }

  Future<void> _rerollCell(
    DateTime date,
    MealSlot slot,
    DishRole role,
    String? currentRecipeId,
  ) async {
    final cellKey = (AppDateUtils.dateOnly(date), slot, role);
    if (currentRecipeId != null) {
      rejectedByCell.putIfAbsent(cellKey, () => {}).add(currentRecipeId);
    }

    final inventory = ref.read(inventoryListProvider).value ?? const [];
    final schedule =
        ref.read(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final settings =
        ref.read(generatorSettingsStreamProvider).value ?? const GeneratorSettings();
    final mealTimes = ref.read(mealScheduleStreamProvider).value ?? const {};
    final now = ref.read(nowProvider);

    final req = GenerationRequest(
      startDate: widget.requestParams.startDate,
      dayCount: widget.requestParams.dayCount,
      slotsToGenerate: widget.requestParams.slotsToGenerate,
      overwriteUnlocked: widget.requestParams.overwriteUnlocked,
      existingMeals: widget.existingMeals,
      recipes: widget.recipes,
      inventory: inventory,
      shopSchedule: schedule,
      settings: settings,
      now: now,
      mealTimes: mealTimes,
      random: Random(),
      rejectedByCell: rejectedByCell,
      restrictToCells: {cellKey},
    );

    final newResult = generateMealPlan(req);
    setState(() {
      for (final newProp in newResult.proposals) {
        final index = proposals.indexWhere(
          (p) =>
              AppDateUtils.isSameDay(p.date, newProp.date) &&
              p.slot == newProp.slot &&
              p.role == newProp.role,
        );
        if (index != -1) {
          proposals[index] = newProp;
        } else {
          proposals.add(newProp);
        }
      }
      warnings.addAll(newResult.warnings);
    });
  }

  Future<void> _rerollSelected() async {
    if (selectedCells.isEmpty) return;

    for (final cell in selectedCells) {
      final propIndex = proposals.indexWhere(
        (p) =>
            AppDateUtils.isSameDay(p.date, cell.$1) &&
            p.slot == cell.$2 &&
            p.role == cell.$3,
      );
      if (propIndex != -1 && proposals[propIndex].recipeId != null) {
        rejectedByCell
            .putIfAbsent(cell, () => {})
            .add(proposals[propIndex].recipeId!);
      }
    }

    final inventory = ref.read(inventoryListProvider).value ?? const [];
    final schedule =
        ref.read(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final settings =
        ref.read(generatorSettingsStreamProvider).value ?? const GeneratorSettings();
    final mealTimes = ref.read(mealScheduleStreamProvider).value ?? const {};
    final now = ref.read(nowProvider);

    final req = GenerationRequest(
      startDate: widget.requestParams.startDate,
      dayCount: widget.requestParams.dayCount,
      slotsToGenerate: widget.requestParams.slotsToGenerate,
      overwriteUnlocked: widget.requestParams.overwriteUnlocked,
      existingMeals: widget.existingMeals,
      recipes: widget.recipes,
      inventory: inventory,
      shopSchedule: schedule,
      settings: settings,
      now: now,
      mealTimes: mealTimes,
      random: Random(),
      rejectedByCell: rejectedByCell,
      restrictToCells: selectedCells,
    );

    final newResult = generateMealPlan(req);
    setState(() {
      for (final newProp in newResult.proposals) {
        final index = proposals.indexWhere(
          (p) =>
              AppDateUtils.isSameDay(p.date, newProp.date) &&
              p.slot == newProp.slot &&
              p.role == newProp.role,
        );
        if (index != -1) {
          proposals[index] = newProp;
        } else {
          proposals.add(newProp);
        }
      }
      warnings.addAll(newResult.warnings);
      selectedCells.clear();
    });
  }

  Future<void> _rerollAll() async {
    for (final prop in proposals) {
      if (prop.recipeId != null) {
        final cellKey = (AppDateUtils.dateOnly(prop.date), prop.slot, prop.role);
        rejectedByCell.putIfAbsent(cellKey, () => {}).add(prop.recipeId!);
      }
    }

    final inventory = ref.read(inventoryListProvider).value ?? const [];
    final schedule =
        ref.read(shopScheduleStreamProvider).value ?? const ShopSchedule();
    final settings =
        ref.read(generatorSettingsStreamProvider).value ?? const GeneratorSettings();
    final mealTimes = ref.read(mealScheduleStreamProvider).value ?? const {};
    final now = ref.read(nowProvider);

    final req = GenerationRequest(
      startDate: widget.requestParams.startDate,
      dayCount: widget.requestParams.dayCount,
      slotsToGenerate: widget.requestParams.slotsToGenerate,
      overwriteUnlocked: widget.requestParams.overwriteUnlocked,
      existingMeals: widget.existingMeals,
      recipes: widget.recipes,
      inventory: inventory,
      shopSchedule: schedule,
      settings: settings,
      now: now,
      mealTimes: mealTimes,
      random: Random(),
      rejectedByCell: rejectedByCell,
    );

    final newResult = generateMealPlan(req);
    setState(() {
      proposals = List.from(newResult.proposals);
      warnings.addAll(newResult.warnings);
      selectedCells.clear();
    });
  }

  Future<void> _applyProposals(BuildContext context) async {
    final repo = ref.read(plannerRepositoryProvider);
    final existingByCellRole = {
      for (final m in widget.existingMeals)
        (AppDateUtils.dateOnly(m.date), m.slot, m.role): m,
    };

    for (final prop in proposals) {
      if (prop.recipeId == null && prop.reason == GenerationReason.none) continue;
      final cellKey = (AppDateUtils.dateOnly(prop.date), prop.slot, prop.role);
      final existing = existingByCellRole[cellKey];

      final meal = PlannedMeal(
        id: existing?.id ?? IdGenerator.nextId(),
        date: prop.date,
        slot: prop.slot,
        role: prop.role,
        recipeId: prop.recipeId,
        customTitle: existing?.customTitle,
        locked: existing?.locked ?? false,
        servings: existing?.servings ?? 4,
        turnedOutWell: existing?.turnedOutWell ?? false,
        outcomeMarkedAt: existing?.outcomeMarkedAt,
        ingredientsDeductedAt: existing?.ingredientsDeductedAt,
      );
      await repo.saveMeal(meal);
    }

    if (context.mounted) {
      context.go('/planner');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Jídelníček byl úspěšně vygenerován a uložen.'),
        ),
      );
    }
  }

  String _reasonLabel(GenerationReason reason) {
    return switch (reason) {
      GenerationReason.template => AppStrings.reasonTemplate,
      GenerationReason.experiment => AppStrings.reasonExperiment,
      GenerationReason.normal => AppStrings.reasonNormal,
      GenerationReason.fromInventory => AppStrings.reasonFromInventory,
      GenerationReason.none => AppStrings.reasonNone,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final recipeById = {for (final r in widget.recipes) r.id: r};

    final byDate = <DateTime, List<Proposal>>{};
    for (final prop in proposals) {
      final d = AppDateUtils.dateOnly(prop.date);
      byDate.putIfAbsent(d, () => []).add(prop);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.previewTitle),
        actions: [
          TextButton.icon(
            onPressed: _rerollAll,
            icon: const Icon(Icons.refresh),
            label: const Text(AppStrings.regerateAll),
          ),
          if (selectedCells.isNotEmpty)
            TextButton.icon(
              onPressed: _rerollSelected,
              icon: const Icon(Icons.autorenew),
              label: Text(AppStrings.regenerateSelected),
            ),
          const SizedBox(width: 8),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.go('/planner'),
                  child: const Text(AppStrings.cancel),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: ElevatedButton(
                  onPressed:
                      proposals.isEmpty ? null : () => _applyProposals(context),
                  child: const Text(AppStrings.applyProposal),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          if (warnings.isNotEmpty)
            Container(
              padding: const EdgeInsets.all(12),
              color: theme.colorScheme.errorContainer,
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Varování generátoru (${warnings.length}):',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                  const SizedBox(height: 4),
                  for (final w in warnings)
                    Text(
                      '• $w',
                      style: TextStyle(
                        color: theme.colorScheme.onErrorContainer,
                      ),
                    ),
                ],
              ),
            ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final entry in byDate.entries) ...[
                  Text(
                    AppDateUtils.formatDayHeader(entry.key),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        children: [
                          for (var i = 0; i < entry.value.length; i++) ...[
                            if (i > 0) const Divider(height: 1),
                            () {
                              final prop = entry.value[i];
                              final cellKey =
                                  (AppDateUtils.dateOnly(prop.date), prop.slot, prop.role);
                              final isSelected = selectedCells.contains(cellKey);
                              final recipe = prop.recipeId != null
                                  ? recipeById[prop.recipeId!]
                                  : null;

                              return CheckboxListTile(
                                value: isSelected,
                                onChanged: (val) {
                                  setState(() {
                                    if (val == true) {
                                      selectedCells.add(cellKey);
                                    } else {
                                      selectedCells.remove(cellKey);
                                    }
                                  });
                                },
                                title: Row(
                                  children: [
                                    SizedBox(
                                      width: 130,
                                      child: Text(
                                        '${prop.slot.label} (${prop.role.label})',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: recipe != null
                                          ? InkWell(
                                              onTap: () => context
                                                  .push('/recipes/${recipe.id}'),
                                              child: Text(
                                                recipe.title,
                                                style: theme.textTheme.bodyMedium
                                                    ?.copyWith(
                                                  color:
                                                      theme.colorScheme.primary,
                                                  decoration:
                                                      TextDecoration.underline,
                                                ),
                                              ),
                                            )
                                          : Text(
                                              prop.note ??
                                                  AppStrings.recipeNotFound,
                                              style: TextStyle(
                                                color: theme.colorScheme.error,
                                              ),
                                            ),
                                    ),
                                  ],
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: Row(
                                    children: [
                                      Chip(
                                        label: Text(_reasonLabel(prop.reason)),
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ],
                                  ),
                                ),
                                secondary: IconButton(
                                  tooltip: AppStrings.rerollAction,
                                  icon: const Icon(Icons.refresh),
                                  onPressed: () => _rerollCell(
                                    prop.date,
                                    prop.slot,
                                    prop.role,
                                    prop.recipeId,
                                  ),
                                ),
                              );
                            }(),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
