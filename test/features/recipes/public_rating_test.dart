import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/recipes/data/noop_public_rating_repository.dart';
import 'package:jidelnicek/features/recipes/domain/recipe_transfer.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  test('NoopPublicRatingRepository isAvailable is false and returns empty streams', () async {
    final repo = NoopPublicRatingRepository();
    expect(repo.isAvailable, isFalse);

    final summary = await repo.watchSummary('r1').first;
    expect(summary, isNull);

    final ratings = await repo.watchRatings('r1').first;
    expect(ratings, isEmpty);
  });

  test('Recipe export does not include personal ratings or notes', () {
    final recipe = createTestRecipe(id: 'r1', title: 'Test Recipe');
    final jsonStr = RecipeTransferService.exportRecipesToJson([recipe]);

    expect(jsonStr.contains('rating'), isFalse);
    expect(jsonStr.contains('stars'), isFalse);
    expect(jsonStr.contains('note'), isFalse);
  });
}
