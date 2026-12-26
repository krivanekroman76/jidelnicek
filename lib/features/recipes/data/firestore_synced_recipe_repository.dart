import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/recipe.dart';
import '../domain/recipe_repository.dart';
import 'drift_recipe_repository.dart';

/// Firestore-synced implementation of [RecipeRepository] for family sharing, wrapping [DriftRecipeRepository].
class FirestoreSyncedRecipeRepository implements RecipeRepository {
  FirestoreSyncedRecipeRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftRecipeRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftRecipeRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('recipes');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final data = doc.data();
          final recipe = Recipe.fromJson(data);
          await _driftRepo.saveRecipe(recipe);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<Recipe>> watchRecipes() => _driftRepo.watchRecipes();

  @override
  Future<List<Recipe>> getRecipes() => _driftRepo.getRecipes();

  @override
  Stream<Recipe?> watchRecipe(String id) => _driftRepo.watchRecipe(id);

  @override
  Future<Recipe?> getRecipe(String id) => _driftRepo.getRecipe(id);

  @override
  Future<void> saveRecipe(Recipe recipe) async {
    await _driftRepo.saveRecipe(recipe);
    try {
      await _remoteRef.doc(recipe.id).set(recipe.toJson());
    } catch (_) {}
  }

  @override
  Future<void> deleteRecipe(String id) async {
    await _driftRepo.deleteRecipe(id);
    try {
      await _remoteRef.doc(id).delete();
    } catch (_) {}
  }

  @override
  Future<void> setCooked(String id, bool cooked) async {
    await _driftRepo.setCooked(id, cooked);
    final recipe = await getRecipe(id);
    if (recipe != null) {
      try {
        await _remoteRef.doc(id).set(recipe.toJson());
      } catch (_) {}
    }
  }
}
