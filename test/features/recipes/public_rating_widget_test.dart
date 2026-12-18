import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/recipes/data/noop_public_rating_repository.dart';
import 'package:jidelnicek/features/recipes/data/public_rating_providers.dart';
import 'package:jidelnicek/features/recipes/data/recipe_providers.dart';
import 'package:jidelnicek/features/recipes/domain/public_rating.dart';
import 'package:jidelnicek/features/recipes/domain/public_rating_repository.dart';
import 'package:jidelnicek/features/recipes/presentation/recipe_detail_screen.dart';
import '../../helpers/test_fixtures.dart';

class FakeAvailablePublicRatingRepository implements PublicRatingRepository {
  @override
  bool get isAvailable => true;

  @override
  Stream<PublicRatingSummary?> watchSummary(String recipeId) {
    return Stream.value(
      PublicRatingSummary(recipeId: recipeId, average: 4.8, count: 12),
    );
  }

  @override
  Stream<List<PublicRating>> watchRatings(String recipeId) {
    return Stream.value(const []);
  }

  @override
  Future<PublicRating?> myRating(String recipeId) async => null;

  @override
  Future<void> submit(PublicRating rating) async {}

  @override
  Future<void> delete(String recipeId) async {}
}

void main() {
  final recipe = createTestRecipe(id: 'r_pub_test', title: 'Public Test Recipe');

  testWidgets('RecipeDetailScreen shows Veřejné hodnocení section when isAvailable is true', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          recipeDetailProvider('r_pub_test').overrideWithValue(AsyncValue.data(recipe)),
          publicRatingRepositoryProvider.overrideWithValue(FakeAvailablePublicRatingRepository()),
        ],
        child: const MaterialApp(
          home: RecipeDetailScreen(recipeId: 'r_pub_test'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Veřejné hodnocení'), findsOneWidget);
    expect(find.textContaining('4.8 ★'), findsOneWidget);
  });

  testWidgets('RecipeDetailScreen hides Veřejné hodnocení section when isAvailable is false', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          recipeDetailProvider('r_pub_test').overrideWithValue(AsyncValue.data(recipe)),
          publicRatingRepositoryProvider.overrideWithValue(NoopPublicRatingRepository()),
        ],
        child: const MaterialApp(
          home: RecipeDetailScreen(recipeId: 'r_pub_test'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Veřejné hodnocení'), findsNothing);
  });
}
