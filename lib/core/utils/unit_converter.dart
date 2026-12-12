import '../../features/recipes/domain/ingredient.dart';

/// Utilities for normalizing ingredient names and performing unit conversions.
abstract final class UnitConverter {
  /// Normalizes a string by converting to lowercase, removing diacritics,
  /// and trimming whitespace.
  static String normalizeName(String text) {
    var result = text.trim().toLowerCase();
    const withDiacritics = 'áäčďéěíľĺňóôöŕřšťúůüýžÁÄČĎÉĚÍĽĹŇÓÔÖŔŘŠŤÚŮÜÝŽ';
    const withoutDiacritics = 'aacdeeillnooorrstuuuyzaacdeeillnooorrstuuuyz';

    final buffer = StringBuffer();
    for (var i = 0; i < result.length; i++) {
      final char = result[i];
      final index = withDiacritics.indexOf(char);
      if (index != -1) {
        buffer.write(withoutDiacritics[index]);
      } else {
        buffer.write(char);
      }
    }

    return buffer.toString().replaceAll(RegExp(r'\s+'), ' ');
  }

  /// Returns whether two [IngredientUnit]s belong to the same unit dimension.
  static bool areUnitsCompatible(IngredientUnit a, IngredientUnit b) {
    if (a == b) return true;
    if ((a == IngredientUnit.g || a == IngredientUnit.kg) &&
        (b == IngredientUnit.g || b == IngredientUnit.kg)) {
      return true;
    }
    if ((a == IngredientUnit.ml || a == IngredientUnit.l) &&
        (b == IngredientUnit.ml || b == IngredientUnit.l)) {
      return true;
    }
    return false;
  }

  /// Converts [amount] from unit [from] to unit [to].
  ///
  /// Throws [ArgumentError] if the units are incompatible.
  static double convertUnitAmount(
    double amount,
    IngredientUnit from,
    IngredientUnit to,
  ) {
    if (from == to) return amount;
    if (!areUnitsCompatible(from, to)) {
      throw ArgumentError('Incompatible unit conversion from $from to $to');
    }

    // Mass conversions
    if (from == IngredientUnit.g && to == IngredientUnit.kg) {
      return amount / 1000.0;
    }
    if (from == IngredientUnit.kg && to == IngredientUnit.g) {
      return amount * 1000.0;
    }

    // Volume conversions
    if (from == IngredientUnit.ml && to == IngredientUnit.l) {
      return amount / 1000.0;
    }
    if (from == IngredientUnit.l && to == IngredientUnit.ml) {
      return amount * 1000.0;
    }

    return amount;
  }
}
