import 'dart:convert';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/strings.dart';
import '../data/recipe_providers.dart';
import '../domain/recipe.dart';
import '../domain/recipe_transfer.dart';

/// Screen for picking and importing recipes from JSON files.
class RecipesImportScreen extends ConsumerStatefulWidget {
  const RecipesImportScreen({super.key});

  @override
  ConsumerState<RecipesImportScreen> createState() =>
      _RecipesImportScreenState();
}

class _RecipesImportScreenState extends ConsumerState<RecipesImportScreen> {
  bool _isLoading = false;
  RecipeImportPreview? _preview;
  List<Recipe>? _importedRecipes;
  ImportPolicy _policy = ImportPolicy.skip;
  String? _errorMessage;

  Future<void> _pickFile() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['json', 'pdf'],
      );

      if (result.isEmpty) return;

      final PlatformFile file = result.first;
      final name = file.name.toLowerCase();

      if (name.endsWith('.pdf')) {
        if (!mounted) return;
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Upozornění'),
            content: const Text(AppStrings.pdfImportNotSupported),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });

      String jsonString;
      if (!kIsWeb && file.path != null) {
        final f = File(file.path!);
        jsonString = await f.readAsString();
      } else {
        final bytes = await file.xFile.readAsBytes();
        jsonString = utf8.decode(bytes);
      }

      final existing = await ref.read(recipeRepositoryProvider).getRecipes();
      final preview =
          RecipeTransferService.validateAndPreviewImport(jsonString, existing);

      setState(() {
        _preview = preview;
        _importedRecipes = preview.allImported;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = '${AppStrings.importInvalidFormat}\n$e';
      });
    }
  }

  Future<void> _confirmImport() async {
    if (_importedRecipes == null || _preview == null) return;

    setState(() => _isLoading = true);
    try {
      final existing = await ref.read(recipeRepositoryProvider).getRecipes();
      final updatedList = RecipeTransferService.processImport(
        _importedRecipes!,
        existing,
        _policy,
      );

      final repo = ref.read(recipeRepositoryProvider);
      for (final recipe in updatedList) {
        await repo.saveRecipe(recipe);
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppStrings.importSuccess(
                updatedList.length - existing.length,
              ),
            ),
          ),
        );
        context.pop();
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Chyba při ukládání receptů: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.importTitle),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                children: [
                  if (_errorMessage != null) ...[
                    Card(
                      color: theme.colorScheme.errorContainer,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          _errorMessage!,
                          style: TextStyle(
                            color: theme.colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  if (_preview == null) ...[
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 400),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Icon(Icons.download_outlined, size: 64),
                            const SizedBox(height: 16),
                            const Text(
                              AppStrings.importFilePrompt,
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 24),
                            ElevatedButton.icon(
                              onPressed: _pickFile,
                              icon: const Icon(Icons.folder_open),
                              label: const Text(AppStrings.importSelectFile),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ] else ...[
                    Text(
                      AppStrings.importPreviewTitle,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.importPreviewNew(_preview!.newCount),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              AppStrings.importPreviewDuplicates(
                                _preview!.duplicateCount,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Text(AppStrings.importPolicyLabel),
                    const SizedBox(height: 8),
                    RadioListTile<ImportPolicy>(
                      title: const Text(AppStrings.importPolicySkip),
                      value: ImportPolicy.skip,
                      groupValue: _policy,
                      onChanged: (val) => setState(() => _policy = val!),
                    ),
                    RadioListTile<ImportPolicy>(
                      title: const Text(AppStrings.importPolicyCopy),
                      value: ImportPolicy.importAsCopy,
                      groupValue: _policy,
                      onChanged: (val) => setState(() => _policy = val!),
                    ),
                    RadioListTile<ImportPolicy>(
                      title: const Text(AppStrings.importPolicyOverwrite),
                      value: ImportPolicy.overwrite,
                      groupValue: _policy,
                      onChanged: (val) => setState(() => _policy = val!),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: _confirmImport,
                      icon: const Icon(Icons.check),
                      label: const Text(AppStrings.importConfirmButton),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
