import 'dart:convert';

import '../../../core/strings.dart';
import '../../../core/utils/id_generator.dart';
import '../../../core/utils/unit_converter.dart';
import 'recipe.dart';

/// Duplicate resolution policy during recipe import.
enum ImportPolicy {
  skip,
  importAsCopy,
  overwrite,
}

/// Preview data computed when validating an imported recipe file.
class RecipeImportPreview {
  const RecipeImportPreview({
    required this.newRecipes,
    required this.duplicateRecipes,
    required this.allImported,
  });

  final List<Recipe> newRecipes;
  final List<Recipe> duplicateRecipes;
  final List<Recipe> allImported;

  int get newCount => newRecipes.length;
  int get duplicateCount => duplicateRecipes.length;
}

/// Domain service for serializing recipes to JSON and processing imports.
abstract final class RecipeTransferService {
  /// Current supported format version for exported recipe JSON files.
  static const int exportFormatVersion = 2;

  /// Serializes [recipes] into the standard JSON export format string.
  static String exportRecipesToJson(List<Recipe> recipes) {
    final payload = {
      'format': 'jidelnicek.recipes',
      'formatVersion': exportFormatVersion,
      'exportedAt': DateTime.now().toIso8601String(),
      'recipes': recipes.map((r) => r.toJson()).toList(),
    };
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  /// Validates [jsonString] and compares against [existingRecipes] to build an [RecipeImportPreview].
  ///
  /// Throws a format exception or [FormatException] with a Czech error message if invalid.
  static RecipeImportPreview validateAndPreviewImport(
    String jsonString,
    List<Recipe> existingRecipes,
  ) {
    Map<String, dynamic> data;
    try {
      final decoded = jsonDecode(jsonString);
      if (decoded is! Map<String, dynamic>) {
        throw FormatException(AppStrings.importInvalidFormat);
      }
      data = decoded;
    } catch (_) {
      throw FormatException(AppStrings.importInvalidFormat);
    }

    final format = data['format'] as String?;
    if (format != 'jidelnicek.recipes') {
      throw FormatException(AppStrings.importInvalidFormat);
    }

    final version = (data['formatVersion'] as num?)?.toInt() ?? 1;
    if (version > exportFormatVersion) {
      throw FormatException(AppStrings.importUnsupportedVersion);
    }

    final rawRecipes = data['recipes'];
    if (rawRecipes is! List<dynamic>) {
      throw FormatException(AppStrings.importInvalidFormat);
    }

    final importedList = <Recipe>[];
    for (final item in rawRecipes) {
      if (item is! Map) {
        throw FormatException(AppStrings.importInvalidFormat);
      }
      try {
        final recipe = Recipe.fromJson(Map<String, dynamic>.from(item));
        if (recipe.id.isEmpty || recipe.title.trim().isEmpty) {
          throw FormatException(AppStrings.importInvalidFormat);
        }
        importedList.add(recipe);
      } catch (_) {
        throw FormatException(AppStrings.importInvalidFormat);
      }
    }

    final existingIds = {for (final r in existingRecipes) r.id};
    final existingTitles = {
      for (final r in existingRecipes)
        UnitConverter.normalizeName(r.title),
    };

    final newRecipes = <Recipe>[];
    final duplicateRecipes = <Recipe>[];

    for (final recipe in importedList) {
      final normTitle = UnitConverter.normalizeName(recipe.title);
      if (existingIds.contains(recipe.id) || existingTitles.contains(normTitle)) {
        duplicateRecipes.add(recipe);
      } else {
        newRecipes.add(recipe);
      }
    }

    return RecipeImportPreview(
      newRecipes: newRecipes,
      duplicateRecipes: duplicateRecipes,
      allImported: importedList,
    );
  }

  /// Processes imported recipes according to the chosen [policy].
  static List<Recipe> processImport(
    List<Recipe> importedRecipes,
    List<Recipe> existingRecipes,
    ImportPolicy policy,
  ) {
    final existingById = {for (final r in existingRecipes) r.id: r};
    final existingByTitle = {
      for (final r in existingRecipes)
        UnitConverter.normalizeName(r.title): r,
    };

    final result = List<Recipe>.from(existingRecipes);

    for (final recipe in importedRecipes) {
      final normTitle = UnitConverter.normalizeName(recipe.title);
      final matchById = existingById[recipe.id];
      final matchByTitle = existingByTitle[normTitle];
      final match = matchById ?? matchByTitle;

      if (match != null) {
        if (policy == ImportPolicy.skip) {
          continue;
        } else if (policy == ImportPolicy.overwrite) {
          result.removeWhere(
            (r) => r.id == match.id || UnitConverter.normalizeName(r.title) == normTitle,
          );
          result.add(recipe);
        } else if (policy == ImportPolicy.importAsCopy) {
          result.add(recipe.copyWith(id: IdGenerator.nextId()));
        }
      } else {
        result.add(recipe);
      }
    }

    return result;
  }
}
