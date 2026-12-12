import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/core/utils/unit_converter.dart';
import 'package:jidelnicek/features/recipes/domain/ingredient.dart';

void main() {
  group('UnitConverter.normalizeName', () {
    test('removes diacritics, lowercases, and trims whitespace', () {
      expect(UnitConverter.normalizeName('  Množství  Cibule '), 'mnozstvi cibule');
      expect(UnitConverter.normalizeName('Špekáčky / Párek'), 'spekacky / parek');
      expect(UnitConverter.normalizeName('Česnekový olej'), 'cesnekovy olej');
    });
  });

  group('UnitConverter.areUnitsCompatible', () {
    test('mass units g and kg are compatible', () {
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.g, IngredientUnit.kg), isTrue);
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.kg, IngredientUnit.g), isTrue);
    });

    test('volume units ml and l are compatible', () {
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.ml, IngredientUnit.l), isTrue);
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.l, IngredientUnit.ml), isTrue);
    });

    test('incompatible units return false', () {
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.g, IngredientUnit.ml), isFalse);
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.pcs, IngredientUnit.kg), isFalse);
      expect(UnitConverter.areUnitsCompatible(IngredientUnit.tsp, IngredientUnit.tbsp), isFalse);
    });
  });

  group('UnitConverter.convertUnitAmount', () {
    test('converts mass correctly', () {
      expect(UnitConverter.convertUnitAmount(1500, IngredientUnit.g, IngredientUnit.kg), 1.5);
      expect(UnitConverter.convertUnitAmount(2.5, IngredientUnit.kg, IngredientUnit.g), 2500);
    });

    test('converts volume correctly', () {
      expect(UnitConverter.convertUnitAmount(750, IngredientUnit.ml, IngredientUnit.l), 0.75);
      expect(UnitConverter.convertUnitAmount(2, IngredientUnit.l, IngredientUnit.ml), 2000);
    });

    test('throws for incompatible conversion', () {
      expect(
        () => UnitConverter.convertUnitAmount(10, IngredientUnit.g, IngredientUnit.l),
        throwsArgumentError,
      );
    });
  });
}
