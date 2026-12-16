import '../../../core/utils/unit_converter.dart';
import '../../recipes/domain/recipe.dart';

/// Built-in list of common default staple ingredients (excluding flour and sugar).
const List<String> kDefaultStapleNames = [
  'sůl',
  'pepř',
  'kmín',
  'majoránka',
  'paprika sladká mletá',
  'skořice',
  'bobkový list',
  'nové koření',
  'olej',
  'ocet',
];

/// Scans recipe ingredients against [kDefaultStapleNames], filtering out any
/// that already exist in [existingNormalizedStaples].
List<String> suggestStaplesFromRecipes(
  List<Recipe> recipes,
  Set<String> existingNormalizedStaples,
) {
  final found = <String>{};
  final defaultNormalized =
      kDefaultStapleNames.map(UnitConverter.normalizeName).toSet();

  for (final recipe in recipes) {
    for (final ing in recipe.ingredients) {
      final normName = UnitConverter.normalizeName(ing.name);
      if (defaultNormalized.contains(normName) &&
          !existingNormalizedStaples.contains(normName)) {
        found.add(ing.name);
      }
    }
  }

  return found.toList()..sort();
}
