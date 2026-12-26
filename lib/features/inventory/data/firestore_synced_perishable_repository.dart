import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/inventory_lot.dart';
import '../domain/perishable_profile.dart';
import '../domain/perishable_repository.dart';
import 'drift_perishable_repository.dart';

/// Firestore-synced implementation of [PerishableRepository] for family sharing, wrapping [DriftPerishableRepository].
class FirestoreSyncedPerishableRepository implements PerishableRepository {
  FirestoreSyncedPerishableRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftPerishableRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftPerishableRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _profilesRef =>
      _firestore.collection('families').doc(_familyId).collection('perishable_profiles');

  CollectionReference<Map<String, dynamic>> get _lotsRef =>
      _firestore.collection('families').doc(_familyId).collection('inventory_lots');

  void _initSync() {
    _profilesRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final profile = PerishableProfile.fromJson(doc.data());
          await _driftRepo.saveProfile(profile);
        } catch (_) {}
      }
    });

    _lotsRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final lot = InventoryLot.fromJson(doc.data());
          await _driftRepo.saveLot(lot);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<PerishableProfile>> watchProfiles() => _driftRepo.watchProfiles();

  @override
  Future<List<PerishableProfile>> getProfiles() => _driftRepo.getProfiles();

  @override
  Future<void> saveProfile(PerishableProfile profile) async {
    await _driftRepo.saveProfile(profile);
    try {
      await _profilesRef.doc(profile.normalizedName).set(profile.toJson());
    } catch (_) {}
  }

  @override
  Future<void> deleteProfile(String normalizedName) async {
    await _driftRepo.deleteProfile(normalizedName);
    try {
      await _profilesRef.doc(normalizedName).delete();
    } catch (_) {}
  }

  @override
  Stream<List<InventoryLot>> watchLots() => _driftRepo.watchLots();

  @override
  Future<List<InventoryLot>> getLots() => _driftRepo.getLots();

  @override
  Future<void> saveLot(InventoryLot lot) async {
    await _driftRepo.saveLot(lot);
    try {
      await _lotsRef.doc(lot.id).set(lot.toJson());
    } catch (_) {}
  }

  @override
  Future<void> deleteLot(String id) async {
    await _driftRepo.deleteLot(id);
    try {
      await _lotsRef.doc(id).delete();
    } catch (_) {}
  }
}
