import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/manual_shopping_item.dart';
import '../domain/manual_shopping_repository.dart';
import 'drift_manual_shopping_repository.dart';

/// Firestore-synced implementation of [ManualShoppingRepository] for family sharing.
class FirestoreSyncedManualShoppingRepository implements ManualShoppingRepository {
  FirestoreSyncedManualShoppingRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftManualShoppingRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftManualShoppingRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('manual_shopping');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final item = ManualShoppingItem.fromJson(doc.data());
          await _driftRepo.saveItem(item);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<ManualShoppingItem>> watchItems() => _driftRepo.watchItems();

  @override
  Future<List<ManualShoppingItem>> getItems() => _driftRepo.getItems();

  @override
  Future<void> saveItem(ManualShoppingItem item) async {
    await _driftRepo.saveItem(item);
    try {
      await _remoteRef.doc(item.id).set(item.toJson());
    } catch (_) {}
  }

  @override
  Future<void> deleteItem(String id) async {
    await _driftRepo.deleteItem(id);
    try {
      await _remoteRef.doc(id).delete();
    } catch (_) {}
  }

  @override
  Future<void> setChecked(String id, bool checked) async {
    await _driftRepo.setChecked(id, checked);
    final items = await getItems();
    final item = items.where((i) => i.id == id).firstOrNull;
    if (item != null) {
      try {
        await _remoteRef.doc(id).set(item.toJson());
      } catch (_) {}
    }
  }
}
