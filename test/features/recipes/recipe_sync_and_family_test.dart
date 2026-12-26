import 'package:flutter_test/flutter_test.dart';
import 'package:jidelnicek/features/recipes/data/drift_recipe_repository.dart';
import '../../helpers/test_fixtures.dart';

void main() {
  group('Recipe Sync & Idempotence Tests', () {
    test('saving recipe multiple times is idempotent and preserves state', () async {
      final db = createTestDatabase();
      final repo = DriftRecipeRepository(db);

      final recipe = createTestRecipe(id: 'rec_1', title: 'Svíčková');
      await repo.saveRecipe(recipe);
      await repo.saveRecipe(recipe); // second save (idempotent)

      final fetched = await repo.getRecipe('rec_1');
      expect(fetched, isNotNull);
      expect(fetched?.title, 'Svíčková');

      await db.close();
    });

    test('deleting recipe removes it successfully', () async {
      final db = createTestDatabase();
      final repo = DriftRecipeRepository(db);

      final recipe = createTestRecipe(id: 'rec_2', title: 'Guláš');
      await repo.saveRecipe(recipe);
      expect(await repo.getRecipe('rec_2'), isNotNull);

      await repo.deleteRecipe('rec_2');
      expect(await repo.getRecipe('rec_2'), isNull);

      await db.close();
    });
  });
}
