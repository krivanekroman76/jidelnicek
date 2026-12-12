import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../data/recipe_providers.dart';
import '../domain/recipe.dart';
import '../domain/recipe_transfer.dart';

/// Displays all saved recipes with live search, export/import, and quick creation.
class RecipesListScreen extends ConsumerStatefulWidget {
  const RecipesListScreen({super.key});

  @override
  ConsumerState<RecipesListScreen> createState() => _RecipesListScreenState();
}

class _RecipesListScreenState extends ConsumerState<RecipesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Recipe> _filterRecipes(List<Recipe> recipes) {
    final normalized = _query.trim().toLowerCase();
    if (normalized.isEmpty) return recipes;
    return recipes.where((recipe) {
      if (recipe.title.toLowerCase().contains(normalized)) return true;
      return recipe.tags.any((tag) => tag.toLowerCase().contains(normalized));
    }).toList();
  }

  Future<void> _exportRecipes(BuildContext context, List<Recipe> recipes) async {
    if (recipes.isEmpty) return;

    final selectedIds = <String>{for (final r in recipes) r.id};

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: const Text(AppStrings.exportRecipes),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setState(
                        () => selectedIds.addAll(recipes.map((r) => r.id)),
                      ),
                      child: const Text(AppStrings.exportSelectAll),
                    ),
                    TextButton(
                      onPressed: () => setState(() => selectedIds.clear()),
                      child: const Text(AppStrings.exportDeselectAll),
                    ),
                  ],
                ),
                const Divider(),
                SizedBox(
                  height: 300,
                  width: double.maxFinite,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final recipe in recipes)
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
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(AppStrings.cancel),
            ),
            ElevatedButton(
              onPressed: selectedIds.isEmpty
                  ? null
                  : () => Navigator.of(dialogContext).pop(true),
              child: Text(AppStrings.exportCount(selectedIds.length)),
            ),
          ],
        ),
      ),
    );

    if (confirmed != true || selectedIds.isEmpty) return;

    final recipesToExport =
        recipes.where((r) => selectedIds.contains(r.id)).toList();
    final jsonContent =
        RecipeTransferService.exportRecipesToJson(recipesToExport);

    try {
      final bytes = utf8.encode(jsonContent);
      final fileName =
          'jidelnicek_recipes_${DateTime.now().millisecondsSinceEpoch}.json';

      final path = await FilePicker.saveFile(
        dialogTitle: AppStrings.exportRecipes,
        fileName: fileName,
        bytes: Uint8List.fromList(bytes),
      );

      if (path != null && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text(AppStrings.exportSuccess)),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${AppStrings.errorGeneric}\n$e')),
        );
      }
    }
  }

  Future<void> _importRecipes(
    BuildContext context,
    WidgetRef ref,
    List<Recipe> existingRecipes,
  ) async {
    try {
      final picked = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json'],
      );

      if (picked.isEmpty) return;
      final file = picked.single;
      final bytes = await file.xFile.readAsBytes();
      final jsonString = utf8.decode(bytes);

      final preview =
          RecipeTransferService.validateAndPreviewImport(jsonString, existingRecipes);
      var selectedPolicy = ImportPolicy.skip;

      if (!context.mounted) return;

      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (context, setState) => AlertDialog(
            title: const Text(AppStrings.importTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppStrings.importPreviewNew(preview.newCount)),
                const SizedBox(height: 6),
                Text(AppStrings.importPreviewDuplicates(preview.duplicateCount)),
                if (preview.duplicateCount > 0) ...[
                  const SizedBox(height: 16),
                  const Text(
                    AppStrings.importPolicyLabel,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  SegmentedButton<ImportPolicy>(
                    segments: const [
                      ButtonSegment(
                        value: ImportPolicy.skip,
                        label: Text('Přeskočit'),
                      ),
                      ButtonSegment(
                        value: ImportPolicy.importAsCopy,
                        label: Text('Kopie'),
                      ),
                      ButtonSegment(
                        value: ImportPolicy.overwrite,
                        label: Text('Přepsat'),
                      ),
                    ],
                    selected: {selectedPolicy},
                    onSelectionChanged: (set) =>
                        setState(() => selectedPolicy = set.first),
                  ),
                ],
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: const Text(AppStrings.cancel),
              ),
              ElevatedButton(
                onPressed: () => Navigator.of(dialogContext).pop(true),
                child: const Text(AppStrings.importConfirm),
              ),
            ],
          ),
        ),
      );

      if (confirmed != true) return;

      final finalRecipes = RecipeTransferService.processImport(
        preview.allImported,
        existingRecipes,
        selectedPolicy,
      );

      final repo = ref.read(recipeRepositoryProvider);
      for (final recipe in finalRecipes) {
        await repo.saveRecipe(recipe);
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppStrings.importSuccess(preview.allImported.length)),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        final message = e is FormatException
            ? e.message
            : '${AppStrings.errorGeneric}\n$e';
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(message),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesListProvider);
    final recipes = recipesAsync.value ?? const [];

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.recipesTitle),
        actions: [
          IconButton(
            tooltip: AppStrings.exportRecipes,
            icon: const Icon(Icons.upload_file_outlined),
            onPressed:
                recipes.isEmpty ? null : () => _exportRecipes(context, recipes),
          ),
          IconButton(
            tooltip: AppStrings.importRecipes,
            icon: const Icon(Icons.download_outlined),
            onPressed: () => _importRecipes(context, ref, recipes),
          ),
          const SizedBox(width: 4),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/recipes/new'),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.newRecipe),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: AppStrings.searchRecipesHint,
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        tooltip: AppStrings.clear,
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          Expanded(
            child: recipesAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text('${AppStrings.errorGeneric}\n$error'),
                ),
              ),
              data: (recipeList) {
                if (recipeList.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.menu_book_outlined, size: 56),
                          SizedBox(height: 12),
                          Text(
                            AppStrings.noRecipesTitle,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 6),
                          Text(
                            AppStrings.noRecipesSubtitle,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  );
                }

                final filtered = _filterRecipes(recipeList);
                if (filtered.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(AppStrings.noSearchResults),
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final recipe = filtered[index];
                    return _RecipeCard(
                      recipe: recipe,
                      onTap: () => context.push('/recipes/${recipe.id}'),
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

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({
    required this.recipe,
    required this.onTap,
  });

  final Recipe recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalMinutes = recipe.totalMinutes;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      recipe.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (recipe.cooked)
                    Tooltip(
                      message: AppStrings.recipeCookedLabel,
                      child: Icon(
                        Icons.verified_outlined,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                ],
              ),
              if (recipe.description.trim().isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  recipe.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _MetaChip(
                    icon: Icons.people_outline,
                    label: AppStrings.servingsCount(recipe.servings),
                  ),
                  if (totalMinutes > 0)
                    _MetaChip(
                      icon: Icons.schedule,
                      label: '$totalMinutes ${AppStrings.minutesShort}',
                    ),
                  for (final course in recipe.courses)
                    Chip(
                      label: Text(course.label),
                      visualDensity: VisualDensity.compact,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14),
            const SizedBox(width: 4),
            Text(label, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
