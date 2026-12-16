import '../../../core/utils/unit_converter.dart';
import '../../recipes/domain/recipe.dart';
import 'perishable_profile.dart';

const Map<String, (int usable, int? fresh)> kDefaultPerishableDefaults = {
  'mlete maso': (2, 1),
  'kureci prsa': (3, 2),
  'veprove maso': (3, 2),
  'mleko': (5, 3),
  'syr': (14, 7),
  'maslo': (30, 14),
  'jogurt': (10, 5),
  'sunka': (4, 2),
};

List<PerishableProfile> suggestPerishablesFromRecipes(
  List<Recipe> recipes,
  Set<String> existingNormalizedNames,
) {
  final found = <String, String>{}; // normName -> displayName

  for (final recipe in recipes) {
    for (final ing in recipe.ingredients) {
      final normName = UnitConverter.normalizeName(ing.name);
      if (kDefaultPerishableDefaults.containsKey(normName) &&
          !existingNormalizedNames.contains(normName)) {
        found[normName] = ing.name;
      }
    }
  }

  final results = <PerishableProfile>[];
  for (final entry in found.entries) {
    final norm = entry.key;
    final display = entry.value;
    final defaults = kDefaultPerishableDefaults[norm]!;
    results.add(
      PerishableProfile(
        normalizedName: norm,
        displayName: display,
        defaultUsableDays: defaults.$1,
        defaultFreshDays: defaults.$2,
      ),
    );
  }

  results.sort((a, b) => a.displayName.compareTo(b.displayName));
  return results;
}
