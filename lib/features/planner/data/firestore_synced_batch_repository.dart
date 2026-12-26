import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/batch.dart';
import '../domain/batch_repository.dart';
import 'drift_batch_repository.dart';

/// Firestore-synced implementation of [BatchRepository] for family sharing, wrapping [DriftBatchRepository].
class FirestoreSyncedBatchRepository implements BatchRepository {
  FirestoreSyncedBatchRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftBatchRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftBatchRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('batches');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final data = doc.data();
          final batch = Batch.fromJson(data);
          await _driftRepo.saveBatch(batch);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<Batch>> watchBatches() => _driftRepo.watchBatches();

  @override
  Future<List<Batch>> getBatches() => _driftRepo.getBatches();

  @override
  Future<void> saveBatch(Batch batch) async {
    await _driftRepo.saveBatch(batch);
    try {
      await _remoteRef.doc(batch.id).set(batch.toJson());
    } catch (_) {}
  }

  @override
  Future<void> deleteBatch(String id) async {
    await _driftRepo.deleteBatch(id);
    try {
      await _remoteRef.doc(id).delete();
    } catch (_) {}
  }
}
