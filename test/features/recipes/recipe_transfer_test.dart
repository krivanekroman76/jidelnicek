import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/recipes/domain/recipe.dart';
import 'package:jidelnicek/features/recipes/domain/recipe_transfer.dart';

void main() {
  final recipe1 = Recipe(
    id: 'r1',
    title: 'Palačinky',
    description: 'Sladké palačinky',
    createdAt: DateTime(2026, 1, 1),
  );

  final recipe2 = Recipe(
    id: 'r2',
    title: 'Guláš',
    description: 'Hovězí guláš',
    createdAt: DateTime(2026, 1, 2),
  );

  test('export and import round trip succeeds', () {
    final jsonString = RecipeTransferService.exportRecipesToJson([recipe1, recipe2]);
    final preview = RecipeTransferService.validateAndPreviewImport(jsonString, []);

    expect(preview.newCount, 2);
    expect(preview.duplicateCount, 0);
    expect(preview.allImported.length, 2);
    expect(preview.allImported[0].title, 'Palačinky');
  });

  test('detects duplicates by id or normalized title', () {
    final jsonString = RecipeTransferService.exportRecipesToJson([recipe1]);
    final existing = [
      Recipe(
        id: 'r1_diff',
        title: 'palačinky', // Same normalized title
        createdAt: DateTime(2025, 1, 1),
      ),
    ];

    final preview = RecipeTransferService.validateAndPreviewImport(jsonString, existing);
    expect(preview.newCount, 0);
    expect(preview.duplicateCount, 1);
  });

  test('throws FormatException on invalid format name or future version', () {
    const invalidJson = '{"format": "wrong.format", "formatVersion": 1, "recipes": []}';
    expect(
      () => RecipeTransferService.validateAndPreviewImport(invalidJson, []),
      throwsFormatException,
    );

    const futureJson = '{"format": "jidelnicek.recipes", "formatVersion": 99, "recipes": []}';
    expect(
      () => RecipeTransferService.validateAndPreviewImport(futureJson, []),
      throwsFormatException,
    );
  });

  test('processImport honors duplicate policies', () {
    final imported = [recipe1, recipe2];
    final existing = [recipe1]; // r1 is duplicate

    // Policy: skip
    var processed = RecipeTransferService.processImport(imported, existing, ImportPolicy.skip);
    expect(processed.length, 2); // r1 kept once, r2 added

    // Policy: overwrite
    processed = RecipeTransferService.processImport(imported, existing, ImportPolicy.overwrite);
    expect(processed.length, 2);

    // Policy: importAsCopy
    processed = RecipeTransferService.processImport(imported, existing, ImportPolicy.importAsCopy);
    expect(processed.length, 3); // r1 original, r2 added, r1 copy added
  });
}
