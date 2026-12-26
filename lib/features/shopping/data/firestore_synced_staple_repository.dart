import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/staple.dart';
import '../domain/staple_repository.dart';
import 'drift_staple_repository.dart';

/// Firestore-synced implementation of [StapleRepository] for family sharing, wrapping [DriftStapleRepository].
class FirestoreSyncedStapleRepository implements StapleRepository {
  FirestoreSyncedStapleRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftStapleRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftStapleRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('staples');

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

  @override
  Future<void> addStaples(List<Staple> staplesList) async {
    await _driftRepo.addStaples(staplesList);
    for (final staple in staplesList) {
      try {
        await _remoteRef.doc(staple.id).set(staple.toJson());
      } catch (_) {}
    }
  }
}
