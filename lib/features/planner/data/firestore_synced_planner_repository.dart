import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../../../core/utils/app_logger.dart';
import '../domain/planned_meal.dart';
import '../domain/planner_repository.dart';
import 'drift_planner_repository.dart';

/// Firestore-synced implementation of [PlannerRepository] for family sharing, wrapping [DriftPlannerRepository].
class FirestoreSyncedPlannerRepository implements PlannerRepository {
  FirestoreSyncedPlannerRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftPlannerRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftPlannerRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('planner');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final data = doc.data();
          final meal = PlannedMeal.fromJson(data);
          await _driftRepo.saveMeal(meal);
        } catch (e, st) {
          AppLogger.error('FirestoreSyncedPlannerRepository read error', e, st);
        }
      }
    }, onError: (e, st) {
      AppLogger.error('FirestoreSyncedPlannerRepository snapshots error', e, st);
    });
  }

  @override
  Stream<List<PlannedMeal>> watchMealsInRange(DateTime start, DateTime end) =>
      _driftRepo.watchMealsInRange(start, end);

  @override
  Future<List<PlannedMeal>> getMealsInRange(DateTime start, DateTime end) =>
      _driftRepo.getMealsInRange(start, end);

  @override
  Stream<List<PlannedMeal>> watchAllMeals() => _driftRepo.watchAllMeals();

  @override
  Future<List<PlannedMeal>> getAllMeals() => _driftRepo.getAllMeals();

  @override
  Future<void> saveMeal(PlannedMeal meal) async {
    await _driftRepo.saveMeal(meal);
    try {
      await _remoteRef.doc(meal.id).set(meal.toJson());
      AppLogger.firebase('Planner meal synced to Firestore: ${meal.id}');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedPlannerRepository save error', e, st);
    }
  }

  @override
  Future<void> deleteMeal(String id) async {
    await _driftRepo.deleteMeal(id);
    try {
      await _remoteRef.doc(id).delete();
      AppLogger.firebase('Planner meal deleted from Firestore: $id');
    } catch (e, st) {
      AppLogger.error('FirestoreSyncedPlannerRepository delete error', e, st);
    }
  }

  @override
  Future<void> setMealLocked(String id, bool locked) async {
    await _driftRepo.setMealLocked(id, locked);
    final meals = await getAllMeals();
    final meal = meals.where((m) => m.id == id).firstOrNull;
    if (meal != null) {
      try {
        await _remoteRef.doc(id).set(meal.toJson());
      } catch (e, st) {
        AppLogger.error('FirestoreSyncedPlannerRepository setMealLocked error', e, st);
      }
    }
  }

  @override
  Future<void> setTurnedOutWell(String id, bool turnedOutWell, DateTime? markedAt) async {
    await _driftRepo.setTurnedOutWell(id, turnedOutWell, markedAt);
    final meals = await getAllMeals();
    final meal = meals.where((m) => m.id == id).firstOrNull;
    if (meal != null) {
      try {
        await _remoteRef.doc(id).set(meal.toJson());
      } catch (e, st) {
        AppLogger.error('FirestoreSyncedPlannerRepository setTurnedOutWell error', e, st);
      }
    }
  }

  @override
  Future<void> setIngredientsDeductedAt(String id, DateTime deductedAt) async {
    await _driftRepo.setIngredientsDeductedAt(id, deductedAt);
    final meals = await getAllMeals();
    final meal = meals.where((m) => m.id == id).firstOrNull;
    if (meal != null) {
      try {
        await _remoteRef.doc(id).set(meal.toJson());
      } catch (e, st) {
        AppLogger.error('FirestoreSyncedPlannerRepository setIngredientsDeductedAt error', e, st);
      }
    }
  }
}
