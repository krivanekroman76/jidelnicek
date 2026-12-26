import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../../../core/utils/number_utils.dart';
import '../data/public_rating_providers.dart';
import '../data/recipe_providers.dart';
import '../domain/public_rating.dart';
import '../domain/recipe.dart';
import '../domain/recipe_pdf_builder.dart';
import '../domain/recipe_transfer.dart';

/// Displays full details, ingredients, preparation steps, and public ratings for a recipe.
class RecipeDetailScreen extends ConsumerWidget {
  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
  });

  final String recipeId;

  String _sanitizeFilename(String title) {
    return title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  Future<void> _saveFile(
    BuildContext context,
    List<int> bytes,
    String fileName,
  ) async {
    try {
      await FilePicker.saveFile(
        fileName: fileName,
        bytes: Uint8List.fromList(bytes),
      );
      if (!context.mounted) return;
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Úspěšně exportováno: $fileName')),
      );
    } catch (e) {
      if (!context.mounted) return;
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Chyba při exportu: $e')),
      );
    }
  }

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

    if (confirmed != true) return;
    await ref.read(recipeRepositoryProvider).deleteRecipe(recipe.id);
    if (!context.mounted) return;
    // ignore: use_build_context_synchronously
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text(AppStrings.recipeDeleted)),
    );
    if (!context.mounted) return;
    // ignore: use_build_context_synchronously
    context.pop();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recipeAsync = ref.watch(recipeDetailProvider(recipeId));
    final publicRatingRepo = ref.watch(publicRatingRepositoryProvider);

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
              PopupMenuButton<String>(
                tooltip: AppStrings.exportRecipes,
                icon: const Icon(Icons.download_outlined),
                onSelected: (value) async {
                  if (value == 'json') {
                    final jsonStr =
                        RecipeTransferService.exportRecipesToJson([recipe]);
                    final fileName = '${_sanitizeFilename(recipe.title)}.json';
                    if (!context.mounted) return;
                    await _saveFile(context, jsonStr.codeUnits, fileName);
                  } else if (value == 'pdf') {
                    final fileName = '${_sanitizeFilename(recipe.title)}.pdf';
                    final pdfBytes = await RecipePdfBuilder.buildPdf(
                      [recipe],
                      servings: recipe.servings,
                      includePhoto: true,
                    );
                    if (!context.mounted) return;
                    await _saveFile(context, pdfBytes, fileName);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'json',
                    child: Text('Exportovat jako JSON'),
                  ),
                  const PopupMenuItem(
                    value: 'pdf',
                    child: Text('Exportovat jako PDF'),
                  ),
                ],
              ),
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
                      avatar: const Icon(
                        Icons.local_fire_department_outlined,
                        size: 18,
                      ),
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
              if (publicRatingRepo.isAvailable) ...[
                const SizedBox(height: 24),
                Text(
                  'Veřejné hodnocení',
                  style: theme.textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                StreamBuilder<PublicRatingSummary?>(
                  stream: publicRatingRepo.watchSummary(recipe.id),
                  builder: (context, snapshot) {
                    final summary = snapshot.data;
                    if (summary == null || summary.count == 0) {
                      return const Text('Zatím žádné veřejné hodnocení.');
                    }
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.public, color: Colors.amber),
                        title: Text(
                          '${summary.average.toStringAsFixed(1)} ★ (${summary.count})',
                        ),
                      ),
                    );
                  },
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
                                  avatar: const Icon(
                                    Icons.timer_outlined,
                                    size: 16,
                                  ),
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
