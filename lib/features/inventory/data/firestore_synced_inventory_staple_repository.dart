import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/staple.dart';
import '../domain/staple_repository.dart';
import 'drift_staple_repository.dart';

/// Firestore-synced implementation of inventory [StapleRepository] for family sharing.
class FirestoreSyncedInventoryStapleRepository implements StapleRepository {
  FirestoreSyncedInventoryStapleRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftStapleRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftStapleRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('inventory_staples');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final staple = Staple.fromJson(doc.data());
          await _driftRepo.saveStaple(staple);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<Staple>> watchStaples() => _driftRepo.watchStaples();

  @override
  Future<List<Staple>> getStaples() => _driftRepo.getStaples();

  @override
  Future<void> saveStaple(Staple staple) async {
    await _driftRepo.saveStaple(staple);
    try {
      await _remoteRef.doc(staple.id).set(staple.toJson());
    } catch (_) {}
  }

  @override
  Future<void> addStaples(List<Staple> staples) async {
    await _driftRepo.addStaples(staples);
    for (final s in staples) {
      try {
        await _remoteRef.doc(s.id).set(s.toJson());
      } catch (_) {}
    }
  }

  @override
  Future<void> deleteStaple(String id) async {
    await _driftRepo.deleteStaple(id);
    try {
      await _remoteRef.doc(id).delete();
    } catch (_) {}
  }

  @override
  Future<void> setStapleStatus(String id, StapleStatus status) async {
    await _driftRepo.setStapleStatus(id, status);
    final staples = await getStaples();
    final staple = staples.where((s) => s.id == id).firstOrNull;
    if (staple != null) {
      try {
        await _remoteRef.doc(id).set(staple.toJson());
      } catch (_) {}
    }
  }
}
