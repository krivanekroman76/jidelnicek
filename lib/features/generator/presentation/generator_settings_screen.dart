import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../../planner/domain/meal_slot.dart';
import '../../recipes/data/recipe_providers.dart';
import '../../recipes/domain/dish_role.dart';
import '../../recipes/domain/recipe.dart';
import '../data/generator_settings_providers.dart';
import '../domain/generator_settings.dart';

/// Screen for configuring generator settings (repetition window and weekday day profiles).
class GeneratorSettingsScreen extends ConsumerStatefulWidget {
  const GeneratorSettingsScreen({super.key});

  @override
  ConsumerState<GeneratorSettingsScreen> createState() =>
      _GeneratorSettingsScreenState();
}

class _GeneratorSettingsScreenState
    extends ConsumerState<GeneratorSettingsScreen> {
  final TextEditingController windowController = TextEditingController();
  bool initialized = false;

  @override
  void dispose() {
    windowController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(generatorSettingsStreamProvider);
    final recipesAsync = ref.watch(recipesListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.generatorSettingsTitle),
      ),
      body: settingsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (settings) {
          if (!initialized) {
            windowController.text = settings.repetitionWindowDays.toString();
            initialized = true;
          }

          final recipes = recipesAsync.value ?? const [];

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          AppStrings.repetitionWindowLabel,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                      const SizedBox(width: 16),
                      SizedBox(
                        width: 80,
                        child: TextField(
                          controller: windowController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(isDense: true),
                          onSubmitted: (val) {
                            final days = int.tryParse(val) ?? 14;
                            ref
                                .read(generatorSettingsRepositoryProvider)
                                .setRepetitionWindowDays(days);
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 1; i <= 7; i++) ...[
                _WeekdayProfileCard(
                  weekday: i,
                  profile: settings.getProfileForWeekday(i),
                  recipes: recipes,
                ),
                const SizedBox(height: 12),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _WeekdayProfileCard extends ConsumerWidget {
  const _WeekdayProfileCard({
    required this.weekday,
    required this.profile,
    required this.recipes,
  });

  final int weekday;
  final DayProfile profile;
  final List<Recipe> recipes;

  String _weekdayName(int day) {
    return AppStrings.weekdayNames[day - 1];
  }

  Future<void> _editTemplatePool(
    BuildContext context,
    WidgetRef ref,
    MealSlot slot,
  ) async {
    final currentPool = profile.templatePools[slot] ?? const [];
    final selectedIds = Set<String>.from(currentPool);

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) {
          final filteredRecipes = recipes.where((r) {
            if (r.courses.isNotEmpty && !r.courses.contains(slot)) {
              return false;
            }
            return true;
          }).toList();

          return AlertDialog(
            title: Text('Šablona pro ${slot.label} (${_weekdayName(weekday)})'),
            content: SizedBox(
              width: 400,
              height: 350,
              child: filteredRecipes.isEmpty
                  ? const Center(
                      child: Text(
                        'Žádné recepty neodpovídají tomuto chodu.',
                      ),
                    )
                  : ListView(
                      children: [
                        for (final recipe in filteredRecipes)
                          CheckboxListTile(
                            title: Text(recipe.title),
                            value: selectedIds.contains(recipe.id),
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  selectedIds.add(recipe.id);
                                } else {
                                  selectedIds.remove(recipe.id);
                                }
                              });
                            },
                          ),
                      ],
                    ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text(AppStrings.cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(context).pop(true),
                child: const Text(AppStrings.save),
              ),
            ],
          );
        },
      ),
    );

    if (confirmed != true) return;

    await ref
        .read(generatorSettingsRepositoryProvider)
        .setTemplatePool(weekday, slot, selectedIds.toList());
  }

  void _updateRoles(
    WidgetRef ref, {
    Set<DishRole>? lunchRoles,
    Set<DishRole>? dinnerRoles,
  }) {
    var lRoles = lunchRoles ?? profile.lunchRoles;
    var dRoles = dinnerRoles ?? profile.dinnerRoles;

    if (!lRoles.contains(DishRole.main) && !lRoles.contains(DishRole.soup)) {
      lRoles = {...lRoles, DishRole.main};
    }
    if (!dRoles.contains(DishRole.main) && !dRoles.contains(DishRole.soup)) {
      dRoles = {...dRoles, DishRole.main};
    }

    ref.read(generatorSettingsRepositoryProvider).saveDayProfile(
          profile.copyWith(
            lunchRoles: lRoles,
            dinnerRoles: dRoles,
          ),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _weekdayName(weekday),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DropdownButton<DayMode>(
                  value: profile.mode,
                  items: const [
                    DropdownMenuItem(
                      value: DayMode.normal,
                      child: Text(AppStrings.modeNormal),
                    ),
                    DropdownMenuItem(
                      value: DayMode.conservative,
                      child: Text(AppStrings.modeConservative),
                    ),
                    DropdownMenuItem(
                      value: DayMode.experimental,
                      child: Text(AppStrings.modeExperimental),
                    ),
                  ],
                  onChanged: (mode) {
                    if (mode != null) {
                      ref
                          .read(generatorSettingsRepositoryProvider)
                          .saveDayProfile(profile.copyWith(mode: mode));
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('Složení oběda:', style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              children: [
                for (final role in DishRole.values)
                  FilterChip(
                    label: Text(role.label),
                    selected: profile.lunchRoles.contains(role),
                    onSelected: (selected) {
                      final updated = Set<DishRole>.from(profile.lunchRoles);
                      if (selected) {
                        updated.add(role);
                      } else {
                        updated.remove(role);
                      }
                      _updateRoles(ref, lunchRoles: updated);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text('Složení večeře:', style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              children: [
                for (final role in DishRole.values)
                  FilterChip(
                    label: Text(role.label),
                    selected: profile.dinnerRoles.contains(role),
                    onSelected: (selected) {
                      final updated = Set<DishRole>.from(profile.dinnerRoles);
                      if (selected) {
                        updated.add(role);
                      } else {
                        updated.remove(role);
                      }
                      _updateRoles(ref, dinnerRoles: updated);
                    },
                  ),
              ],
            ),
            if (profile.mode == DayMode.conservative) ...[
              const Divider(height: 16),
              Text(
                'Šablony pro sloty:',
                style: theme.textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  for (final slot in MealSlot.values)
                    ActionChip(
                      label: Text(
                        '${slot.label} (${(profile.templatePools[slot] ?? const []).length})',
                      ),
                      onPressed: () => _editTemplatePool(context, ref, slot),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
