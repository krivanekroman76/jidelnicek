import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/database/app_database.dart';
import '../domain/shopping_item.dart';
import '../domain/shopping_repository.dart';
import 'drift_shopping_repository.dart';

/// Firestore-synced implementation of [ShoppingRepository] for family sharing.
class FirestoreSyncedShoppingRepository implements ShoppingRepository {
  FirestoreSyncedShoppingRepository(AppDatabase db, this._familyId, {FirebaseFirestore? firestore})
      : _driftRepo = DriftShoppingRepository(db),
        _firestore = firestore ?? FirebaseFirestore.instance {
    _initSync();
  }

  final String _familyId;
  final DriftShoppingRepository _driftRepo;
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _remoteRef =>
      _firestore.collection('families').doc(_familyId).collection('shopping_items');

  void _initSync() {
    _remoteRef.snapshots().listen((snapshot) async {
      for (final doc in snapshot.docs) {
        try {
          final item = ShoppingItem.fromJson(doc.data());
          await _driftRepo.saveItem(item);
        } catch (_) {}
      }
    });
  }

  @override
  Stream<List<ShoppingItem>> watchItems() => _driftRepo.watchItems();

  @override
  Future<List<ShoppingItem>> getItems() => _driftRepo.getItems();

  @override
  Future<void> saveItem(ShoppingItem item) async {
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

  @override
  Future<void> clearChecked() async {
    await _driftRepo.clearChecked();
    // Re-sync items
    final items = await getItems();
    for (final item in items) {
      try {
        await _remoteRef.doc(item.id).set(item.toJson());
      } catch (_) {}
    }
  }
}
