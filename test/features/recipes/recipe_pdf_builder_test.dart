import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/recipes/domain/recipe_pdf_builder.dart';
import 'package:jidelnicek/features/recipes/domain/recipe_step.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  test('RecipePdfBuilder generates valid PDF bytes starting with %PDF containing Czech characters and steps', () async {
    final recipe = createTestRecipe(
      id: 'pdf_test',
      title: 'Pikantní čínské nudle s hovězím masem (ěščřžýáíéúůďťň)',
      shelfLifeDays: 3,
    );

    final recipeWithManySteps = recipe.copyWith(
      steps: List.generate(
        40,
        (i) => RecipeStep(text: 'Krok číslo ${i + 1} s diakritikou ěščřžýáíéúůďťň', timerMinutes: i + 1),
      ),
    );

    final pdfBytes = await RecipePdfBuilder.buildPdf(
      [recipeWithManySteps],
      servings: 4,
      includePhoto: false,
    );

    expect(pdfBytes, isNotEmpty);
    final header = String.fromCharCodes(pdfBytes.take(4));
    expect(header, '%PDF');
  });
}
