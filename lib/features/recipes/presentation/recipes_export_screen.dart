import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/strings.dart';
import '../data/recipe_providers.dart';
import '../domain/recipe.dart';
import '../domain/recipe_pdf_builder.dart';
import '../domain/recipe_transfer.dart';

/// Screen for selecting multiple recipes and exporting them as JSON or PDF.
class RecipesExportScreen extends ConsumerStatefulWidget {
  const RecipesExportScreen({super.key});

  @override
  ConsumerState<RecipesExportScreen> createState() =>
      _RecipesExportScreenState();
}

class _RecipesExportScreenState extends ConsumerState<RecipesExportScreen> {
  final Set<String> _selectedRecipeIds = {};
  String _searchQuery = '';
  String _format = 'json'; // 'json' or 'pdf'

  String _sanitizeFilename(String title) {
    return title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'_+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');
  }

  Future<void> _exportSelected(List<Recipe> allRecipes) async {
    final recipesToExport =
        allRecipes.where((r) => _selectedRecipeIds.contains(r.id)).toList();
    if (recipesToExport.isEmpty) return;

    try {
      Uint8List bytes;
      String extension;

      if (_format == 'json') {
        final jsonStr = RecipeTransferService.exportRecipesToJson(recipesToExport);
        bytes = Uint8List.fromList(jsonStr.codeUnits);
        extension = 'json';
      } else {
        bytes = await RecipePdfBuilder.buildPdf(recipesToExport);
        extension = 'pdf';
      }

      final fileName = recipesToExport.length == 1
          ? '${_sanitizeFilename(recipesToExport.first.title)}.$extension'
          : 'jidelnicek_recepty_${DateTime.now().millisecondsSinceEpoch}.$extension';

      await FilePicker.saveFile(
        fileName: fileName,
        bytes: bytes,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Úspěšně exportováno: $fileName')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Chyba při exportu: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final recipesAsync = ref.watch(recipesListProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Export receptů'),
      ),
      body: recipesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('${AppStrings.errorGeneric}\n$err')),
        data: (recipes) {
          final query = _searchQuery.trim().toLowerCase();
          final filtered = recipes.where((r) {
            if (query.isEmpty) return true;
            return r.title.toLowerCase().contains(query) ||
                r.tags.any((t) => t.toLowerCase().contains(query));
          }).toList();

          final allSelected = filtered.isNotEmpty &&
              filtered.every((r) => _selectedRecipeIds.contains(r.id));

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: const InputDecoration(
                          hintText: AppStrings.searchRecipesHint,
                          prefixIcon: Icon(Icons.search),
                        ),
                        onChanged: (val) => setState(() => _searchQuery = val),
                      ),
                    ),
                    const SizedBox(width: 12),
                    SegmentedButton<String>(
                      segments: const [
                        ButtonSegment(value: 'json', label: Text('JSON')),
                        ButtonSegment(value: 'pdf', label: Text('PDF')),
                      ],
                      selected: {_format},
                      onSelectionChanged: (set) =>
                          setState(() => _format = set.first),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Text('Vybráno: ${_selectedRecipeIds.length} z ${recipes.length}'),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          if (allSelected) {
                            for (final r in filtered) {
                              _selectedRecipeIds.remove(r.id);
                            }
                          } else {
                            for (final r in filtered) {
                              _selectedRecipeIds.add(r.id);
                            }
                          }
                        });
                      },
                      child: Text(allSelected ? 'Zrušit výběr' : 'Vybrat vše'),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text(AppStrings.noRecipesTitle))
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final recipe = filtered[index];
                          final isSelected = _selectedRecipeIds.contains(recipe.id);

                          return CheckboxListTile(
                            title: Text(recipe.title),
                            subtitle: Text(
                              '${recipe.role.label} • ${recipe.servings} porcí',
                              style: theme.textTheme.bodySmall,
                            ),
                            value: isSelected,
                            onChanged: (val) {
                              setState(() {
                                if (val == true) {
                                  _selectedRecipeIds.add(recipe.id);
                                } else {
                                  _selectedRecipeIds.remove(recipe.id);
                                }
                              });
                            },
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: _selectedRecipeIds.isEmpty
                ? null
                : () => _exportSelected(recipesAsync.value ?? const []),
            icon: const Icon(Icons.download),
            label: Text('Exportovat vybrané (${_selectedRecipeIds.length})'),
          ),
        ),
      ),
    );
  }
}
