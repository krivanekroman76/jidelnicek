import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../data/recipe_providers.dart';
import '../domain/recipe.dart';

/// Screen displaying the list of saved recipes with search, tags filter, and role chips.
class RecipesListScreen extends ConsumerStatefulWidget {
  const RecipesListScreen({super.key});

  @override
  ConsumerState<RecipesListScreen> createState() => _RecipesListScreenState();
}

class _RecipesListScreenState extends ConsumerState<RecipesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedTag = '';
  bool _filterCooked = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.recipesTitle),
        actions: [
          IconButton(
            tooltip: AppStrings.exportRecipes,
            icon: const Icon(Icons.upload_file_outlined),
            onPressed: () => context.push('/recipes/export'),
          ),
          IconButton(
            tooltip: AppStrings.importRecipes,
            icon: const Icon(Icons.download_outlined),
            onPressed: () => context.push('/recipes/import'),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/recipes/new'),
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.newRecipe),
      ),
      body: recipesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('${AppStrings.errorGeneric}\n$error'),
          ),
        ),
        data: (recipes) {
          final query = _searchController.text.trim().toLowerCase();

          final allTags = <String>{};
          for (final r in recipes) {
            allTags.addAll(r.tags);
          }
          final sortedTags = allTags.toList()..sort();

          final filtered = recipes.where((r) {
            if (_filterCooked && !r.cooked) return false;
            if (_selectedTag.isNotEmpty && !r.tags.contains(_selectedTag)) {
              return false;
            }
            if (query.isNotEmpty) {
              final matchesTitle = r.title.toLowerCase().contains(query);
              final matchesDesc = r.description.toLowerCase().contains(query);
              final matchesTag =
                  r.tags.any((t) => t.toLowerCase().contains(query));
              final matchesIngredient = r.ingredients.any(
                (i) => i.name.toLowerCase().contains(query),
              );
              if (!matchesTitle &&
                  !matchesDesc &&
                  !matchesTag &&
                  !matchesIngredient) {
                return false;
              }
            }
            return true;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: AppStrings.searchRecipesHint,
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchController.text.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () {
                                    _searchController.clear();
                                    setState(() {});
                                  },
                                )
                              : null,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    const SizedBox(width: 12),
                    FilterChip(
                      label: const Text('Pouze uvařené'),
                      selected: _filterCooked,
                      onSelected: (val) => setState(() => _filterCooked = val),
                    ),
                  ],
                ),
              ),
              if (sortedTags.isNotEmpty)
                SizedBox(
                  height: 48,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: const Text('Všechny štítky'),
                          selected: _selectedTag.isEmpty,
                          onSelected: (_) => setState(() => _selectedTag = ''),
                        ),
                      ),
                      for (final tag in sortedTags)
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(tag),
                            selected: _selectedTag == tag,
                            onSelected: (_) => setState(() => _selectedTag = tag),
                          ),
                        ),
                    ],
                  ),
                ),
              const Divider(height: 1),
              Expanded(
                child: filtered.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book_outlined, size: 56),
                              const SizedBox(height: 12),
                              Text(
                                AppStrings.noRecipesTitle,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final recipe = filtered[index];
                          return _RecipeCard(recipe: recipe);
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final totalMinutes = recipe.totalMinutes;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/recipes/${recipe.id}'),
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
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (recipe.cooked)
                    const Tooltip(
                      message: 'Uvařeno',
                      child: Icon(
                        Icons.verified_outlined,
                        size: 20,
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
                  Chip(
                    label: Text(recipe.role.label),
                    visualDensity: VisualDensity.compact,
                  ),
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
