import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../../../core/utils/number_utils.dart';
import '../data/recipe_providers.dart';
import '../domain/recipe.dart';

/// Displays full details, ingredients, and preparation steps for a recipe.
class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
  });

  final String recipeId;

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    Recipe recipe,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.deleteRecipeTitle),
        content: Text(AppStrings.deleteRecipeMessage(recipe.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text(AppStrings.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );

    if (confirmed != true || !context.mounted) return;
    await ref.read(recipeRepositoryProvider).deleteRecipe(recipe.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.recipeDeleted)),
    );
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeAsync = ref.watch(recipeDetailProvider(recipeId));

    return recipeAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (error, _) => Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('${AppStrings.errorGeneric}\n$error'),
          ),
        ),
      ),
      data: (recipe) {
        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(title: const Text(AppStrings.recipesTitle)),
            body: const Center(child: Text(AppStrings.recipeNotFound)),
          );
        }

        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(recipe.title),
            actions: [
              IconButton(
                tooltip: AppStrings.edit,
                icon: const Icon(Icons.edit_outlined),
                onPressed: () => context.push('/recipes/${recipe.id}/edit'),
              ),
              IconButton(
                tooltip: AppStrings.delete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => _confirmDelete(context, ref, recipe),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(
                    avatar: const Icon(Icons.people_outline, size: 18),
                    label: Text(AppStrings.servingsCount(recipe.servings)),
                  ),
                  if (recipe.prepMinutes > 0)
                    Chip(
                      avatar: const Icon(Icons.timer_outlined, size: 18),
                      label: Text(
                        '${AppStrings.prepTimeShort}: ${recipe.prepMinutes} ${AppStrings.minutesShort}',
                      ),
                    ),
                  if (recipe.cookMinutes > 0)
                    Chip(
                      avatar: const Icon(Icons.local_fire_department_outlined, size: 18),
                      label: Text(
                        '${AppStrings.cookTimeShort}: ${recipe.cookMinutes} ${AppStrings.minutesShort}',
                      ),
                    ),
                  FilterChip(
                    selected: recipe.cooked,
                    label: const Text(AppStrings.recipeCookedLabel),
                    avatar: Icon(
                      recipe.cooked
                          ? Icons.check_circle
                          : Icons.check_circle_outline,
                      size: 18,
                    ),
                    onSelected: (value) {
                      ref
                          .read(recipeRepositoryProvider)
                          .setCooked(recipe.id, value);
                    },
                  ),
                ],
              ),
              if (recipe.courses.isNotEmpty || recipe.tags.isNotEmpty) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    for (final course in recipe.courses)
                      Chip(label: Text(course.label)),
                    for (final tag in recipe.tags)
                      Chip(
                        label: Text('#$tag'),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
              if (recipe.description.trim().isNotEmpty) ...[
                const SizedBox(height: 16),
                Text(
                  recipe.description,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
              if (recipe.source != null && recipe.source!.trim().isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  '${AppStrings.sourcePrefix}: ${recipe.source}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 24),
              Text(
                AppStrings.ingredientsSection,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (recipe.ingredients.isEmpty)
                const Text(AppStrings.noIngredients)
              else
                Card(
                  child: Column(
                    children: [
                      for (var i = 0; i < recipe.ingredients.length; i++) ...[
                        if (i > 0) const Divider(height: 1),
                        ListTile(
                          dense: true,
                          title: Text(recipe.ingredients[i].name),
                          subtitle: _buildIngredientSubtitle(
                            recipe.ingredients[i].group,
                            recipe.ingredients[i].note,
                          ),
                          trailing: Text(
                            '${NumberUtils.formatAmount(recipe.ingredients[i].amount)} ${recipe.ingredients[i].unit.label}',
                            style: theme.textTheme.titleSmall,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              Text(
                AppStrings.stepsSection,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              if (recipe.steps.isEmpty)
                const Text(AppStrings.noSteps)
              else
                Column(
                  children: [
                    for (var i = 0; i < recipe.steps.length; i++) ...[
                      Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 14,
                            child: Text('${i + 1}'),
                          ),
                          title: Text(recipe.steps[i].text),
                          trailing: recipe.steps[i].timerMinutes != null
                              ? Chip(
                                  avatar: const Icon(Icons.timer_outlined, size: 16),
                                  label: Text(
                                    '${recipe.steps[i].timerMinutes} ${AppStrings.minutesShort}',
                                  ),
                                  visualDensity: VisualDensity.compact,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget? _buildIngredientSubtitle(String? group, String note) {
    final parts = <String>[
      if (group != null && group.trim().isNotEmpty) group.trim(),
      if (note.trim().isNotEmpty) note.trim(),
    ];
    if (parts.isEmpty) return null;
    return Text(parts.join(' • '));
  }
}
